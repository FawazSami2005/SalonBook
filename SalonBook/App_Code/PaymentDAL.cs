using System.Data.SqlClient;

namespace SalonBook
{
    public class PaymentDAL
    {
        // حفظ عملية الدفع
        public bool AddPayment(int reservationId, string method,
                               string status, decimal amount)
        {
            string sql = @"INSERT INTO Payments 
                          (ReservationID, PaymentMethod, PaymentStatus, Amount, PaymentDate)
                          VALUES (@ResID, @Method, @Status, @Amount, GETDATE())";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@ResID", reservationId);
                cmd.Parameters.AddWithValue("@Method", method);
                cmd.Parameters.AddWithValue("@Status", status);
                cmd.Parameters.AddWithValue("@Amount", amount);

                return cmd.ExecuteNonQuery() > 0;
            }
        }
    }
}