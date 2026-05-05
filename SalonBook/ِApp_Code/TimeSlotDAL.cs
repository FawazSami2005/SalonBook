using System.Data;
using System.Data.SqlClient;

namespace SalonBook
{
    public class TimeSlotDAL
    {
        // جلب التواريخ المتاحة لصالون
        public DataTable GetAvailableDates(int salonId)
        {
            string sql = @"SELECT DISTINCT SlotDate
                           FROM TimeSlots
                           WHERE SalonID = @SalonID 
                             AND IsBooked = 0
                             AND SlotDate >= CAST(GETDATE() AS DATE)
                           ORDER BY SlotDate";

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

        // جلب الأوقات المتاحة لتاريخ معين
        public DataTable GetSlotsByDate(int salonId, System.DateTime date)
        {
            string sql = @"SELECT SlotID, SlotTime, IsBooked
                           FROM TimeSlots
                           WHERE SalonID = @SalonID AND SlotDate = @Date
                           ORDER BY SlotTime";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SalonID", salonId);
                cmd.Parameters.AddWithValue("@Date", date);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt;
            }
        }

        // جلب معلومات Slot
        public DataRow GetSlotById(int slotId)
        {
            string sql = "SELECT * FROM TimeSlots WHERE SlotID = @SlotID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SlotID", slotId);
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);
                return dt.Rows.Count > 0 ? dt.Rows[0] : null;
            }
        }

        // حجز موعد (تحويل IsBooked = 1)
        public bool BookSlot(int slotId)
        {
            string sql = "UPDATE TimeSlots SET IsBooked = 1 WHERE SlotID = @SlotID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@SlotID", slotId);
                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}