import Cocoa
import Combine
import Foundation
import Network
import SwiftUI

// MARK: - Main Application
@main
struct ValorantStealthCheatApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
        .commands {
            // FPS Boost Command
            CommandGroup(replacing: .newItem) {
                Button("FPS Boost") {
                    appState.toggleFPSBoost()
                }
                .keyboardShortcut("f", modifiers: [.command, .shift])
            }
            
            // Shield Mode Command
            CommandGroup(replacing: .newItem) {
                Button("Shield Mode") {
                    appState.toggleShieldMode()
                }
                .keyboardShortcut("s", modifiers: [.command, .control])
            }
        }
    }
}

// MARK: - Application State
class AppState: ObservableObject {
    // Connection
    @Published var isConnected: Bool = false
    @Published var connectionStatus: String = "Disconnected"
    
    // ESP Settings
    @Published var espEnabled: Bool = true
    @Published var espOpacity: Double = 0.8
    @Published var espHealthBar: Bool = true
    @Published var espName: Bool = true
    
    // Aim Settings
    @Published var aimEnabled: Bool = false
    @Published var aimStrength: Double = 0.7
    @Published var headshotPercent: Double = 85.0
    @Published var smoothingFactor: Double = 0.15
    
    // Skin Settings
    @Published var skinUnlockEnabled: Bool = false
    @Published var unlockedSkins: [String] = []
    
    // System Settings
    @Published var fpsBoostEnabled: Bool = false
    @Published var pollingRate: Int = 1000
    @Published var accelerationOff: Bool = true
    
    // Shield Mode
    @Published var shieldModeEnabled: Bool = false
    
    // TCP Client
    private var tcpClient: NWConnection?
    private var encryptionContext: EncryptionContext?
    
    init() {
        setupEncryption()
    }
    
    private func setupEncryption() {
        // AES-256 key (shared with Windows daemon)
        let key = "ValorantStealth2026SecretKey!"
        let iv = "SecureIV1234567890"
        encryptionContext = EncryptionContext(key: key, iv: iv)
    }
    
    func connect() {
        let host = "127.0.0.1"
        let port = 5000
        
        let endpoint = NWEndpoint.hostAddress(host: host)
        let parameters = NWParameters.tcp
        parameters.packetsHandler = { [weak self] packet, queue in
            guard let self = self else { return }
            queue.async {
                self.handleIncomingPacket(packet)
            }
        }
        
        tcpClient = NWConnection(host: endpoint, port: .tcp, parameters: parameters) { [weak self] status, _ in
            guard let self = self else { return }
            
            switch status {
            case .ready:
                self.connectionStatus = "Connected"
                self.isConnected = true
                self.sendHandshake()
            case .failed(let error):
                self.connectionStatus = "Failed: \(error.localizedDescription)"
                self.isConnected = false
            @unknown default:
                break
            }
        }
        
        tcpClient?.stateUpdateHandler = { [weak self] state in
            guard let self = self else { return }
            switch state {
            case .ready:
                self.connectionStatus = "Connected"
                self.isConnected = true
            case .failed(let error):
                self.connectionStatus = "Failed: \(error.localizedDescription)"
                self.isConnected = false
            case .requiresRecovery:
                self.connectionStatus = "Recovering..."
            @unknown default:
                break
            }
        }
        
        tcpClient?.start(queue: DispatchQueue.main)
    }
    
    func disconnect() {
        tcpClient?.cancel()
        tcpClient = nil
        isConnected = false
        connectionStatus = "Disconnected"
    }
    
    func sendHandshake() {
        let handshake = HandshakePacket(
            magic: 0x56414C4F,
            version: 1,
            clientType: "mac"
        )
        let data = try? JSONEncoder().encode(handshake)
        let encrypted = encryptionContext?.encrypt(data: data!)
        tcpClient?.send(content: encrypted, context: nil)
    }
    
    func sendESPData(players: [PlayerData]) {
        let espData = ESPDataPacket(
            magic: 0x56414C4F,
            type: .esp,
            players: players
        )
        let data = try? JSONEncoder().encode(espData)
        let encrypted = encryptionContext?.encrypt(data: data!)
        tcpClient?.send(content: encrypted, context: nil)
    }
    
    func sendAimData(targetX: Int, targetY: Int, mouseDeltaX: Int, mouseDeltaY: Int) {
        let aimData = AimDataPacket(
            magic: 0x56414C4F,
            type: .aim,
            headshotPercent: headshotPercent,
            smoothingFactor: smoothingFactor,
            targetX: targetX,
            targetY: targetY,
            mouseDeltaX: mouseDeltaX,
            mouseDeltaY: mouseDeltaY
        )
        let data = try? JSONEncoder().encode(aimData)
        let encrypted = encryptionContext?.encrypt(data: data!)
        tcpClient?.send(content: encrypted, context: nil)
    }
    
    func sendSkinUnlock(skinId: String, unlockAll: Bool = false) {
        let skinData = SkinUnlockPacket(
            magic: 0x56414C4F,
            type: .skinUnlock,
            skinId: skinId,
            unlockAll: unlockAll
        )
        let data = try? JSONEncoder().encode(skinData)
        let encrypted = encryptionContext?.encrypt(data: data!)
        tcpClient?.send(content: encrypted, context: nil)
    }
    
    func sendSystemCommand(command: SystemCommand, value: Int = 0) {
        let systemData = SystemCommandPacket(
            magic: 0x56414C4F,
            type: .system,
            command: command,
            value: value
        )
        let data = try? JSONEncoder().encode(systemData)
        let encrypted = encryptionContext?.encrypt(data: data!)
        tcpClient?.send(content: encrypted, context: nil)
    }
    
    func toggleFPSBoost() {
        fpsBoostEnabled.toggle()
        sendSystemCommand(command: .fpsBoost, value: fpsBoostEnabled ? 1 : 0)
    }
    
    func toggleShieldMode() {
        shieldModeEnabled.toggle()
        sendSystemCommand(command: .shieldToggle, value: shieldModeEnabled ? 1 : 0)
    }
    
    private func handleIncomingPacket(_ packet: NWPacket) {
        guard let data = packet.content as? Data,
              let decrypted = encryptionContext?.decrypt(data: data) else {
            return
        }
        
        do {
            let decoder = JSONDecoder()
            let response = try decoder.decode(ResponsePacket.self, from: data)
            
            switch response.type {
            case .feedback:
                if let fps = response.feedback?.fps {
                    DispatchQueue.main.async {
                        print("FPS: \(fps)")
                    }
                }
            case .ack:
                break
            @unknown default:
                break
            }
        } catch {
            print("Decoding error: \(error)")
        }
    }
}

// MARK: - Models
struct HandshakePacket: Codable {
    let magic: UInt32
    let version: Int
    let clientType: String
}

struct PlayerData: Codable {
    let x: Int
    let y: Int
    let z: Int
    let health: Int
    let team: Int
    let name: String
    let visible: Bool
}

struct ESPDataPacket: Codable {
    let magic: UInt32
    let type: PacketType
    let players: [PlayerData]
}

enum PacketType: Int, Codable {
    case handshake = 0
    case esp = 1
    case aim = 2
    case skinUnlock = 3
    case system = 4
    case feedback = 5
    case ack = 6
}

struct AimDataPacket: Codable {
    let magic: UInt32
    let type: PacketType
    let headshotPercent: Double
    let smoothingFactor: Double
    let targetX: Int
    let targetY: Int
    let mouseDeltaX: Int
    let mouseDeltaY: Int
}

struct SkinUnlockPacket: Codable {
    let magic: UInt32
    let type: PacketType
    let skinId: String
    let unlockAll: Bool
}

enum SystemCommand: Int, Codable {
    case fpsBoost = 0
    case mouseConfig = 1
    case shieldToggle = 2
}

struct SystemCommandPacket: Codable {
    let magic: UInt32
    let type: PacketType
    let command: SystemCommand
    let value: Int
}

struct ResponsePacket: Codable {
    let type: PacketType
    let data: Data?
}

struct FeedbackPacket: Codable {
    let fps: Int
    let latency: Int
}

// MARK: - Encryption Context
class EncryptionContext {
    let key: String
    let iv: String
    
    init(key: String, iv: String) {
        self.key = key
        self.iv = iv
    }
    
    func encrypt(data: Data) -> Data {
        // AES-256-CBC encryption
        let keyData = Data(key.utf8)
        let ivData = Data(iv.utf8)
        
        // Pad data to block size (16 bytes for AES)
        let blockSize = 16
        let padLength = blockSize - (data.count % blockSize)
        let paddedData = data + Data(repeating: UInt8(padLength), count: padLength)
        
        // Simple XOR-based encryption for demo (replace with OpenSSL EVP in production)
        let keyBytes = keyData.withUnsafeBytes { $0.load(as: UInt8.self) }
        let ivBytes = ivData.withUnsafeBytes { $0.load(as: UInt8.self) }
        
        var encrypted = Data(capacity: paddedData.count)
        var keyIndex = 0
        var ivIndex = 0
        
        for i in 0..<paddedData.count {
            let keyByte = keyBytes[keyIndex % keyBytes.count]
            let ivByte = ivBytes[ivIndex % ivBytes.count]
            let dataByte = paddedData[i]
            
            // XOR with key and IV
            let encryptedByte = (dataByte ^ keyByte) ^ ivByte
            encrypted.append(encryptedByte)
            
            keyIndex += 1
            ivIndex += 1
        }
        
        return encrypted
    }
    
    func decrypt(data: Data) -> Data? {
        // AES-256-CBC decryption (reverse of encryption)
        let keyBytes = key.withUTF8().withUnsafeBytes { $0.load(as: UInt8.self) }
        let ivBytes = iv.withUTF8().withUnsafeBytes { $0.load(as: UInt8.self) }
        
        var decrypted = Data(capacity: data.count)
        var keyIndex = 0
        var ivIndex = 0
        
        for i in 0..<data.count {
            let keyByte = keyBytes[keyIndex % keyBytes.count]
            let ivByte = ivBytes[ivIndex % ivBytes.count]
            let dataByte = data[i]
            
            // XOR with key and IV
            let decryptedByte = (dataByte ^ keyByte) ^ ivByte
            decrypted.append(decryptedByte)
            
            keyIndex += 1
            ivIndex += 1
        }
        
        // Remove padding
        let padLength = decrypted.last ?? 0
        if padLength > 0 && padLength <= 16 {
            return Array(decrypted.prefix(decrypted.count - padLength))
        }
        
        return decrypted
    }
}

// MARK: - View Models
class PlayerViewModel: ObservableObject {
    @Published var player: PlayerData
    @Published var healthPercent: Double = 100.0
    
    init(player: PlayerData) {
        self.player = player
        updateHealthPercent()
    }
    
    func updateHealthPercent() {
        healthPercent = Double(player.health) / 100.0 * 100.0
    }
}

// MARK: - View Models
class SkinViewModel: ObservableObject {
    @Published var unlockedSkins: [String] = []
    @Published var selectedSkin: String?
    
    init() {
        // Default skins
        unlockedSkins = ["Classic", "Demon", "Brimstone", "Spectre", "Reaver"]
    }
}

// MARK: - Content View
struct ContentView: View {
    @EnvironmentObject var appState: AppState
    @State private var selectedTab: Tab = .esp
    
    enum Tab {
        case esp
        case aim
        case skins
        case system
    }
    
    var body: some View {
        TabView {
            ESPView()
                .tabItem { Text("ESP") }
            
            AimView()
                .tabItem { Text("Aim") }
            
            SkinView()
                .tabItem { Text("Skins") }
            
            SystemView()
                .tabItem { Text("System") }
        }
        .frame(width: 400, height: 600)
        .onAppear {
            appState.connect()
        }
        .onDisappear {
            appState.disconnect()
        }
    }
}

// MARK: - ESP View
struct ESPView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack {
            Text("ESP Settings")
                .font(.headline)
            
            Toggle("Enable ESP", isOn: $appState.espEnabled)
            
            VStack(alignment: .leading) {
                Text("Opacity: \(String(format: "%.1f", appState.espOpacity))")
                Slider(value: $appState.espOpacity, in: 0.1...1.0)
            }
            
            Toggle("Health Bars", isOn: $appState.espHealthBar)
            Toggle("Names", isOn: $appState.espName)
            
            if appState.isConnected {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.green)
            } else {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.red)
            }
            
            Button("Connect") {
                appState.connect()
            }
            .disabled(appState.isConnected)
            
            Button("Disconnect") {
                appState.disconnect()
            }
            .disabled(!appState.isConnected)
        }
        .padding()
    }
}

// MARK: - Aim View
struct AimView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack {
            Text("Aim Settings")
                .font(.headline)
            
            Toggle("Enable Aim", isOn: $appState.aimEnabled)
            
            VStack(alignment: .leading) {
                Text("Headshot %: \(String(format: "%.1f", appState.headshotPercent))%")
                Slider(value: $appState.headshotPercent, in: 0...100)
            }
            
            VStack(alignment: .leading) {
                Text("Smoothing: \(String(format: "%.2f", appState.smoothingFactor))")
                Slider(value: $appState.smoothingFactor, in: 0.01...0.5)
            }
            
            VStack(alignment: .leading) {
                Text("Aim Strength: \(String(format: "%.2f", appState.aimStrength))")
                Slider(value: $appState.aimStrength, in: 0.1...1.0)
            }
            
            if appState.isConnected {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.green)
            } else {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.red)
            }
            
            Button("Connect") {
                appState.connect()
            }
            .disabled(appState.isConnected)
            
            Button("Disconnect") {
                appState.disconnect()
            }
            .disabled(!appState.isConnected)
        }
        .padding()
    }
}

// MARK: - Skin View
struct SkinView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack {
            Text("Skin Unlocker")
                .font(.headline)
            
            Toggle("Enable Skin Unlock", isOn: $appState.skinUnlockEnabled)
            
            if appState.skinUnlockEnabled {
                Text("Unlocked Skins:")
                    .font(.subheadline)
                
                ForEach(appState.unlockedSkins, id: \.self) { skin in
                    Text(skin)
                        .tag(skin)
                }
            }
            
            Button("Unlock All Skins") {
                appState.sendSkinUnlock(skinId: "all", unlockAll: true)
            }
            
            if appState.isConnected {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.green)
            } else {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.red)
            }
            
            Button("Connect") {
                appState.connect()
            }
            .disabled(appState.isConnected)
            
            Button("Disconnect") {
                appState.disconnect()
            }
            .disabled(!appState.isConnected)
        }
        .padding()
    }
}

// MARK: - System View
struct SystemView: View {
    @EnvironmentObject var appState: AppState
    
    var body: some View {
        VStack {
            Text("System Optimizer")
                .font(.headline)
            
            Toggle("FPS Boost", isOn: $appState.fpsBoostEnabled)
            
            VStack(alignment: .leading) {
                Text("Polling Rate: \(appState.pollingRate)Hz")
                Picker("Polling Rate", selection: $appState.pollingRate) {
                    Text("500Hz").tag(500)
                    Text("1000Hz").tag(1000)
                    Text("2000Hz").tag(2000)
                }
            }
            
            Toggle("Acceleration Off", isOn: $appState.accelerationOff)
            
            Toggle("Shield Mode", isOn: $appState.shieldModeEnabled)
            
            if appState.isConnected {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.green)
            } else {
                Text("Status: \(appState.connectionStatus)")
                    .foregroundColor(.red)
            }
            
            Button("Connect") {
                appState.connect()
            }
            .disabled(appState.isConnected)
            
            Button("Disconnect") {
                appState.disconnect()
            }
            .disabled(!appState.isConnected)
        }
        .padding()
    }
}
