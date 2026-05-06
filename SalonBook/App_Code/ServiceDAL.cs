using System.Data;
using System.Data.SqlClient;

namespace SalonBook
{
    public class ServiceDAL
    {
        // ===== عرض خدمات صالون معين =====
        public DataTable GetServicesBySalon(int salonId)
        {
            string sql = @"SELECT ServiceID, ServiceName, Description, Price, Duration
                           FROM Services
                           WHERE SalonID = @SalonID
                           ORDER BY ServiceID DESC";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        // ===== جلب خدمة واحدة بالـ ID =====
        public DataRow GetServiceById(int serviceId)
        {
            string sql = "SELECT * FROM Services WHERE ServiceID = @ServiceID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@ServiceID", serviceId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt.Rows.Count > 0 ? dt.Rows[0] : null;
            }
        }

        // ===== إضافة خدمة جديدة =====
        public bool AddService(int salonId, string name, string description,
                               decimal price, int duration)
        {
            string sql = @"INSERT INTO Services (SalonID, ServiceName, Description, Price, Duration)
                           VALUES (@SalonID, @Name, @Desc, @Price, @Duration)";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Desc", description);
                cmd.Parameters.AddWithValue("@Price", price);
                cmd.Parameters.AddWithValue("@Duration", duration);

                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // ===== حذف خدمة =====
        public bool DeleteService(int serviceId)
        {
            string sql = "DELETE FROM Services WHERE ServiceID = @ServiceID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@ServiceID", serviceId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}