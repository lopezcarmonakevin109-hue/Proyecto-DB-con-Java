/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package farmacia;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class FarmaciaDAO {

    // ===========================================
    // 1. LISTAR MEDICINAS
    // ===========================================
    public List<Medicina> listarMedicinas() {
        List<Medicina> lista = new ArrayList<>();
        String sql = "SELECT id_medicina, nombre, descripcion, precio, stock, imagen FROM medicinas ORDER BY id_medicina";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Medicina m = new Medicina(
                    rs.getInt("id_medicina"),
                    rs.getString("nombre"),
                    rs.getString("descripcion"),
                    rs.getDouble("precio"),
                    rs.getInt("stock"),
                    rs.getString("imagen")  // <-- ya correcto
                );
                lista.add(m);
            }

        } catch (SQLException e) {
            System.err.println("Error listando medicinas: " + e.getMessage());
        }

        return lista;
    }

    // ===========================================
    // 2. OBTENER UNA MEDICINA POR ID
    // ===========================================
    public Medicina obtenerMedicinaPorId(int id) {
        String sql = "SELECT id_medicina, nombre, descripcion, precio, stock, imagen FROM medicinas WHERE id_medicina = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Medicina(
                        rs.getInt("id_medicina"),
                        rs.getString("nombre"),
                        rs.getString("descripcion"),
                        rs.getDouble("precio"),
                        rs.getInt("stock"),
                        rs.getString("imagen")
                    );
                }
            }

        } catch (SQLException e) {
            System.err.println("Error obteniendo medicina: " + e.getMessage());
        }

        return null;
    }

    // ===========================================
    // 3. ACTUALIZAR STOCK
    // ===========================================
    public void actualizarStock(int id, int nuevoStock) {
        String sql = "UPDATE medicinas SET stock = ? WHERE id_medicina = ?";

        try (Connection con = Conexion.conectar();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, nuevoStock);
            ps.setInt(2, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            System.err.println("Error actualizando stock: " + e.getMessage());
        }
    }
}
