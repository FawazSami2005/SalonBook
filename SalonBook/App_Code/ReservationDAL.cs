using System.Data;
using System.Data.SqlClient;

namespace SalonBook
{
    public class ReservationDAL
    {
        // ===== إنشاء حجز جديد =====
        public int CreateReservation(int userId, int salonId, int serviceId,
                                     int slotId, decimal totalPrice)
        {
            string sql = @"INSERT INTO Reservations 
                          (UserID, SalonID, ServiceID, SlotID, TotalPrice, Status)
                          VALUES (@UserID, @SalonID, @ServiceID, @SlotID, @Price, 'Confirmed');
                          SELECT SCOPE_IDENTITY();";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@UserID", userId);
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                cmd.Parameters.AddWithValue("@ServiceID", serviceId);
                cmd.Parameters.AddWithValue("@SlotID", slotId);
                cmd.Parameters.AddWithValue("@Price", totalPrice);

                object result = cmd.ExecuteScalar();
                return result != null ? int.Parse(result.ToString()) : 0;
            }
        }

        // ===== حجوزات مستخدم معين فقط (مهم!) =====
        public DataTable GetReservationsByUser(int userId)
        {
            string sql = @"SELECT r.ReservationID, s.SalonName, sv.ServiceName,
                                  ts.SlotDate, ts.SlotTime, r.TotalPrice, r.Status
                           FROM Reservations r
                           JOIN Salons s     ON r.SalonID   = s.SalonID
                           JOIN Services sv  ON r.ServiceID = sv.ServiceID
                           JOIN TimeSlots ts ON r.SlotID    = ts.SlotID
                           WHERE r.UserID = @UserID
                           ORDER BY r.CreatedAt DESC";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                // ⭐ هذا السطر المهم - يفلتر حسب المستخدم
                cmd.Parameters.AddWithValue("@UserID", userId);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        // ===== حجوزات صالون معين (لـ Owner) =====
        public DataTable GetReservationsBySalon(int salonId)
        {
            string sql = @"SELECT r.ReservationID, r.TotalPrice, r.Status, r.CreatedAt,
                                  u.FullName AS CustomerName, u.Phone AS CustomerPhone,
                                  sv.ServiceName, sv.Duration,
                                  ts.SlotDate, ts.SlotTime
                           FROM Reservations r
                           JOIN Users u      ON r.UserID    = u.UserID
                           JOIN Services sv  ON r.ServiceID = sv.ServiceID
                           JOIN TimeSlots ts ON r.SlotID    = ts.SlotID
                           WHERE r.SalonID = @SalonID
                           ORDER BY ts.SlotDate DESC, ts.SlotTime DESC";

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

        // ===== تحديث حالة الحجز =====
        public bool UpdateReservationStatus(int reservationId, string status)
        {
            string sql = @"UPDATE Reservations 
                           SET Status = @Status 
                           WHERE ReservationID = @ResID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@ResID", reservationId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }

        // ===== إلغاء حجز =====
        public bool CancelReservation(int reservationId)
        {
            string sql = @"UPDATE Reservations 
                           SET Status = 'Cancelled' 
                           WHERE ReservationID = @ResID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@ResID", reservationId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}