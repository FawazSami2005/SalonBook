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
            // لو المستخدم مسجل دخول، وجّهه للرئيسية
            if (Session["UserID"] != null)
                Response.Redirect("Home.aspx");
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            // التحقق من البيانات
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ShowError("الرجاء تعبئة البريد وكلمة المرور");
                return;
            }

            // محاولة تسجيل الدخول
            UserDAL dal = new UserDAL();
            UserModel user = dal.Login(email, password);

            if (user != null)
            {
                // تسجيل دخول ناجح — حفظ في Session
                Session["UserID"] = user.UserID;
                Session["UserName"] = user.FullName;
                Session["UserRole"] = user.Role;

                // التوجيه حسب الدور
                if (user.Role == "Admin")
                    Response.Redirect("Admin/Dashboard.aspx");
                else if (user.Role == "Owner")
                    Response.Redirect("Owner/Dashboard.aspx");
                else
                    Response.Redirect("Home.aspx");
            }
            else
            {
                ShowError("البريد أو كلمة المرور غير صحيحة");
            }
        }

        private void ShowError(string message)
        {
            lblMsg.Text = message;
            lblMsg.Visible = true;
        }
    }
}