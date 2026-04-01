package csms.services;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.List;
import java.util.ArrayList;

import csms.entity.ServiceRequest;

public class AdminServices {

	private static final String URL = "jdbc:postgresql://localhost:5432/csms";
	private static final String USERNAME = "postgres";
	private static final String PASSWORD = "123";
	private static Connection connection;
	// Static block → runs once when class loads
	static {
		try {
			Class.forName("org.postgresql.Driver");
			System.out.println("PostgreSQL Driver Loaded Successfully");
			connection = DriverManager.getConnection(URL, USERNAME, PASSWORD);
		} catch (ClassNotFoundException e) {
			e.printStackTrace();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}

	public List<ServiceRequest> getAllRequests() {

		List<ServiceRequest> list = new ArrayList<>();

		String sql = "SELECT * FROM service_requests";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {
				ServiceRequest r = new ServiceRequest();
				r.setRequestId(rs.getInt("request_id"));
				r.setUserId(rs.getInt("user_id"));
				r.setServiceId(rs.getInt("service_id"));
				r.setIssueType(rs.getString("issue_type"));
				r.setDescription(rs.getString("description"));
				r.setStatus(rs.getString("status"));
				r.setCreatedAt(rs.getTimestamp("created_at"));
				list.add(r);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}
}