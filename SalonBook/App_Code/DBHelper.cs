using System.Configuration;
using System.Data.SqlClient;

namespace SalonBook
{
    public class DBHelper
    {
        // قراءة Connection String من Web.config
        private static string connStr =
            ConfigurationManager.ConnectionStrings["SalonDB"].ConnectionString;

        // فتح اتصال جديد بقاعدة البيانات
        public static SqlConnection GetConnection()
        {
            SqlConnection con = new SqlConnection(connStr);
            con.Open();
            return con;
        }
    }
}