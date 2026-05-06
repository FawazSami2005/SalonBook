using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace SalonBook
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // لو المستخدم مسجل دخول بالفعل، وجّهه حسب دوره
            if (Session["UserID"] != null)
            {
                RedirectByRole(Session["UserRole"].ToString());
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            // ١. أخذ القيم
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // ٢. التحقق من البيانات
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowError("الرجاء إدخال البريد وكلمة المرور");
                return;
            }

            try
            {
                // ٣. محاولة تسجيل الدخول
                UserDAL dal = new UserDAL();
                UserModel user = dal.Login(email, password);

                if (user != null)
                {
                    // نجح الدخول → احفظ في Session
                    Session["UserID"] = user.UserID;
                    Session["UserName"] = user.FullName;
                    Session["UserRole"] = user.Role;

                    // وجّه حسب الدور
                    RedirectByRole(user.Role);
                }
                else
                {
                    ShowError("البريد الإلكتروني أو كلمة المرور غير صحيحة");
                }
            }
            catch (Exception ex)
            {
                ShowError("خطأ: " + ex.Message);
            }
        }

        private void RedirectByRole(string role)
        {
            switch (role)
            {
                case "Admin":
                    Response.Redirect("Admin/Dashboard.aspx");
                    break;
                case "Owner":
                    Response.Redirect("Owner/Dashboard.aspx");
                    break;
                default:
                    Response.Redirect("Home.aspx");
                    break;
            }
        }

        private void ShowError(string message)
        {
            lblMsg.Text = message;
            lblMsg.Visible = true;
        }
    }
}