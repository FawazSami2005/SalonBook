using System.Data.SqlClient;

namespace SalonBook
{
    public class UserModel
    {
        public int UserID { get; set; }
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Role { get; set; }
    }

    public class UserDAL
    {
        // ===== تسجيل الدخول =====
        public UserModel Login(string email, string password)
        {
            UserModel user = null;

            // مهم: استخدام LTRIM/RTRIM لإزالة المسافات الزائدة
            string sql = @"SELECT UserID, FullName, Email, Phone, Role
                           FROM Users
                           WHERE LTRIM(RTRIM(Email)) = LTRIM(RTRIM(@Email))
                             AND LTRIM(RTRIM(Password)) = LTRIM(RTRIM(@Password))";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Email", email.Trim());
                cmd.Parameters.AddWithValue("@Password", password.Trim());

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    user = new UserModel
                    {
                        UserID = (int)dr["UserID"],
                        FullName = dr["FullName"].ToString().Trim(),
                        Email = dr["Email"].ToString().Trim(),
                        Phone = dr["Phone"].ToString().Trim(),
                        Role = dr["Role"].ToString().Trim()
                    };
                }
            }
            return user;
        }

        // ===== التحقق من وجود الإيميل =====
        public bool EmailExists(string email)
        {
            string sql = @"SELECT COUNT(*) FROM Users 
                           WHERE LTRIM(RTRIM(Email)) = LTRIM(RTRIM(@Email))";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@Email", email.Trim());
                return (int)cmd.ExecuteScalar() > 0;
            }
        }

        // ===== تسجيل مستخدم جديد =====
        public int Register(string fullName, string email, string phone,
                            string password, string role)
        {
            string sql = @"INSERT INTO Users (FullName, Email, Phone, Password, Role)
                           VALUES (@FullName, @Email, @Phone, @Password, @Role);
                           SELECT SCOPE_IDENTITY();";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                // مهم: Trim قبل الحفظ
                cmd.Parameters.AddWithValue("@FullName", fullName.Trim());
                cmd.Parameters.AddWithValue("@Email", email.Trim());
                cmd.Parameters.AddWithValue("@Phone", phone.Trim());
                cmd.Parameters.AddWithValue("@Password", password.Trim());
                cmd.Parameters.AddWithValue("@Role", role.Trim());

                object result = cmd.ExecuteScalar();
                return result != null ? int.Parse(result.ToString()) : 0;
            }
        }

        // ===== جلب SalonID لصاحب الصالون =====
        public int GetSalonIdByOwner(int ownerId)
        {
            string sql = "SELECT SalonID FROM Salons WHERE OwnerID = @OwnerID";

            using (SqlConnection con = DBHelper.GetConnection())
            using (SqlCommand cmd = new SqlCommand(sql, con))
            {
                cmd.Parameters.AddWithValue("@OwnerID", ownerId);
                object result = cmd.ExecuteScalar();
                return result != null ? int.Parse(result.ToString()) : 0;
            }
        }
    }
}