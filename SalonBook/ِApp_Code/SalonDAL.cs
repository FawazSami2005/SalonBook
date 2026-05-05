using System.Data;
using System.Data.SqlClient;

namespace SalonBook
{
    public class SalonDAL
    {
        // ===== عرض كل الصالونات الموافق عليها =====
        public DataTable GetAllApprovedSalons()
        {
            string sql = @"SELECT SalonID, SalonName, Location, Description,
                                  ImagePath, Rating
                           FROM Salons
                           WHERE IsApproved = 1
                           ORDER BY Rating DESC";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        // ===== جلب صالون واحد بالـ ID =====
        public DataRow GetSalonById(int salonId)
        {
            string sql = "SELECT * FROM Salons WHERE SalonID = @SalonID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt.Rows.Count > 0 ? dt.Rows[0] : null;
            }
        }

        // ===== إضافة صالون جديد =====
        public int AddSalon(int ownerId, string name, string location,
                            string description, string imagePath)
        {
            string sql = @"INSERT INTO Salons (OwnerID, SalonName, Location,
                                              Description, ImagePath, IsApproved)
                           VALUES (@OwnerID, @Name, @Location, @Desc, @Image, 0);
                           SELECT SCOPE_IDENTITY();";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@OwnerID", ownerId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Location", location);
                cmd.Parameters.AddWithValue("@Desc", description);
                cmd.Parameters.AddWithValue("@Image", imagePath);

                object result = cmd.ExecuteScalar();
                return result != null ? int.Parse(result.ToString()) : 0;
            }
        }

        // ===== جلب إحصائيات الصالون =====
        public DataRow GetSalonStats(int salonId)
        {
            string sql = @"SELECT 
                            (SELECT COUNT(*) FROM Reservations WHERE SalonID = @SalonID) AS TotalBookings,
                            (SELECT COUNT(*) FROM Reservations WHERE SalonID = @SalonID AND Status = 'Confirmed') AS Confirmed,
                            (SELECT COUNT(*) FROM Reservations WHERE SalonID = @SalonID AND Status = 'Pending') AS Pending,
                            (SELECT ISNULL(SUM(TotalPrice), 0) FROM Reservations WHERE SalonID = @SalonID AND Status = 'Confirmed') AS Revenue,
                            (SELECT COUNT(*) FROM Services WHERE SalonID = @SalonID) AS ServicesCount";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt.Rows.Count > 0 ? dt.Rows[0] : null;
            }
        }

        // ===== تحديث بيانات الصالون =====
        public bool UpdateSalon(int salonId, string name, string location, string description)
        {
            string sql = @"UPDATE Salons 
                           SET SalonName = @Name, Location = @Location, Description = @Desc
                           WHERE SalonID = @SalonID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Location", location);
                cmd.Parameters.AddWithValue("@Desc", description);

                return cmd.ExecuteNonQuery() > 0;
            }
        }
        // ===== جلب الصالونات بانتظار الموافقة =====
        public DataTable GetPendingSalons()
        {
            string sql = @"SELECT s.SalonID, s.SalonName, s.Location, s.Description,
                          s.ImagePath, s.CreatedAt, u.FullName AS OwnerName,
                          u.Email AS OwnerEmail, u.Phone AS OwnerPhone
                   FROM Salons s
                   JOIN Users u ON s.OwnerID = u.UserID
                   WHERE s.IsApproved = 0
                   ORDER BY s.CreatedAt DESC";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        // ===== الموافقة على صالون =====
        public bool ApproveSalon(int salonId)
        {
            string sql = "UPDATE Salons SET IsApproved = 1 WHERE SalonID = @SalonID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // ===== رفض (حذف) صالون =====
        public bool RejectSalon(int salonId)
        {
            string sql = "DELETE FROM Salons WHERE SalonID = @SalonID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // ===== إحصائيات الأدمن =====
        public DataRow GetAdminStats()
        {
            string sql = @"SELECT 
                    (SELECT COUNT(*) FROM Users WHERE Role = 'Customer') AS TotalCustomers,
                    (SELECT COUNT(*) FROM Users WHERE Role = 'Owner') AS TotalOwners,
                    (SELECT COUNT(*) FROM Salons WHERE IsApproved = 1) AS TotalSalons,
                    (SELECT COUNT(*) FROM Salons WHERE IsApproved = 0) AS PendingSalons,
                    (SELECT COUNT(*) FROM Reservations) AS TotalReservations,
                    (SELECT ISNULL(SUM(TotalPrice), 0) FROM Reservations WHERE Status = 'Confirmed') AS TotalRevenue";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt.Rows.Count > 0 ? dt.Rows[0] : null;
            }
        }
    }
}