package com.example.easy_remote.widgets

import java.io.IOException
import java.net.DatagramPacket
import java.net.DatagramSocket
import java.net.InetAddress
import java.net.NetworkInterface
import java.net.SocketException

/**
 * Wakes a device on the local network (an LG webOS TV with "Turn on via Wi-Fi" enabled) by
 * broadcasting a magic packet: six 0xFF bytes, then the MAC address sixteen times.
 */
internal object WakeOnLan {
    private val PORTS = listOf(9, 7)
    private const val ROUNDS = 3
    private const val ROUND_GAP_MS = 120L

    /** Accepts `AA:BB:CC:DD:EE:FF`, `aa-bb-…` or twelve bare hex digits. */
    fun parseMac(text: String): ByteArray? {
        val hex = text.filterNot { it == ':' || it == '-' || it == '.' || it.isWhitespace() }
        if (hex.length != 12) return null
        return try {
            ByteArray(6) { hex.substring(it * 2, it * 2 + 2).toInt(16).toByte() }
        } catch (e: NumberFormatException) {
            null
        }
    }

    fun magicPacket(mac: ByteArray): ByteArray =
        ByteArray(6) { 0xFF.toByte() } + ByteArray(16 * 6) { mac[it % 6] }

    /**
     * Sends the packet a few times (TVs on Wi-Fi often miss a single one). Throws when it could
     * not be sent on any network; a packet that was sent is never confirmed by the TV.
     */
    @Throws(IOException::class)
    fun send(mac: ByteArray) {
        val payload = magicPacket(mac)
        val targets = broadcastAddresses()
        val socket = DatagramSocket()
        try {
            socket.broadcast = true
            var sent = false
            var lastError: IOException? = null
            for (round in 0 until ROUNDS) {
                if (round > 0) Thread.sleep(ROUND_GAP_MS)
                for (address in targets) {
                    for (port in PORTS) {
                        try {
                            socket.send(DatagramPacket(payload, payload.size, address, port))
                            sent = true
                        } catch (e: IOException) {
                            lastError = e
                        }
                    }
                }
            }
            if (!sent) throw lastError ?: IOException("No network to send the wake packet on")
        } finally {
            socket.close()
        }
    }

    /** Each connected network's own broadcast address, plus the limited broadcast address. */
    private fun broadcastAddresses(): List<InetAddress> {
        val directed = try {
            NetworkInterface.getNetworkInterfaces()?.toList().orEmpty()
                .filter { it.isUp && !it.isLoopback }
                .flatMap { it.interfaceAddresses }
                .mapNotNull { it.broadcast }
        } catch (e: SocketException) {
            emptyList()
        }
        return (directed + InetAddress.getByName("255.255.255.255")).distinct()
    }
}
