package csms.services;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Timestamp;
import java.util.List;
import java.util.ArrayList;

import csms.entity.ServiceRequest;
import csms.entity.Services;
import csms.entity.User;

public class UserServices {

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

	public int save(User user) {

		int res = 0;
		String sql = "INSERT INTO users(name, email, password, phone, role) VALUES (?, ?, ?, ?, ?)";

		try (PreparedStatement psmt = connection.prepareStatement(sql)) {

			psmt.setString(1, user.getName());
			psmt.setString(2, user.getEmail());
			psmt.setString(3, user.getPassword());
			psmt.setString(4, user.getPhoneNo());
			psmt.setString(5, user.getRole());

			res = psmt.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return res;
	}

	public User findByEmail(String email) {
		User user = null; // keep it first null if any user find then store them in user
		String sql = "SELECT * FROM users WHERE email=?";

		try {
			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setString(1, email);
			ResultSet rs = ps.executeQuery();

			// if any user exist then
			if (rs.next()) {
				user = new User();
				user.setUserId(rs.getInt("user_id"));
				user.setName(rs.getString("name"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setPhoneNo(rs.getString("phone"));
				user.setRole(rs.getString("role"));
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return user;
	}

//    Service Fetch Method
	public List<Services> getAllServices() {
		List<Services> list = new ArrayList<Services>();
		String sql = "SELECT * FROM services";

		try {
			PreparedStatement ps = connection.prepareStatement(sql);
			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				Services s = new Services();

				s.setServiceId(rs.getInt("service_id"));
				s.setServiceName(rs.getString("service_name"));
				s.setPrice(rs.getDouble("price"));
				s.setEstimatedTime(rs.getString("estimated_time"));

				list.add(s);

			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return list;
	}

	public void saveRequest(int userId, int serviceId, String issueType, String description) {

		String sql = "INSERT INTO service_requests(user_id,service_id,issue_type,description,status,created_at) VALUES(?,?,?,?,?,?)";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);

			ps.setInt(1, userId);

			ps.setInt(2, serviceId);

			ps.setString(3, issueType);

			ps.setString(4, description);

			ps.setString(5, "Pending");

			ps.setTimestamp(6, new Timestamp(System.currentTimeMillis()));

			ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	public List<ServiceRequest> getRequestsByUser(int userId) {

		List<ServiceRequest> list = new ArrayList<>();

		String sql = "SELECT * FROM service_requests WHERE user_id = ?";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			while (rs.next()) {

				ServiceRequest req = new ServiceRequest();

				req.setRequestId(rs.getInt("request_id"));
				req.setUserId(rs.getInt("user_id"));
				req.setServiceId(rs.getInt("service_id"));
				req.setIssueType(rs.getString("issue_type"));
				req.setDescription(rs.getString("description"));
				req.setStatus(rs.getString("status"));
				req.setCreatedAt(rs.getTimestamp("created_at"));
				req.setResolvedAt(rs.getTimestamp("resolved_at"));

				list.add(req);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return list;
	}

	public int getUserRequestCount(int userId) {

		int count = 0;

		String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id=?";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;
	}

	public int getTotalRequests(int userId) {

		int count = 0;

		String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id=?";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;
	}

	public int getPendingRequests(int userId) {

		int count = 0;

		String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id=? AND status='Pending'";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;
	}

	public int getCompletedRequests(int userId) {

		int count = 0;

		String sql = "SELECT COUNT(*) FROM service_requests WHERE user_id=? AND status='Completed'";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, userId);

			ResultSet rs = ps.executeQuery();

			if (rs.next()) {
				count = rs.getInt(1);
			}

		} catch (Exception e) {
			e.printStackTrace();
		}

		return count;
	}

	public void updateProfile(int userId, String name, String email, String phone) {

		String sql = "UPDATE users SET name=?,email=?,phone=? WHERE user_id=?";

		try {

			PreparedStatement ps = connection.prepareStatement(sql);

			ps.setString(1, name);
			ps.setString(2, email);
			ps.setString(3, phone);
			ps.setInt(4, userId);

			ps.executeUpdate();

		} catch (Exception e) {
			e.printStackTrace();
		}

	}

	public boolean updatePassword(String email, String password) {
		boolean status = false;
		String sql = "UPDATE users SET password=? WHERE email=?";
		try {
			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setString(1, password);
			ps.setString(2, email);
			int rows = ps.executeUpdate();
			if (rows > 0) {
				status = true;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	public void deleteRequest(int requestId) {
		String sql = "DELETE FROM service_requests WHERE request_id=?";
		try {
			PreparedStatement ps = connection.prepareStatement(sql);
			ps.setInt(1, requestId);
			ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
}