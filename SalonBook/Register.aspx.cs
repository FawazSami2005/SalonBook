using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;



namespace SalonBook
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // لو المستخدم مسجل دخول، وجّهه للرئيسية
            if (Session["UserID"] != null)
                Response.Redirect("Home.aspx");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            // ١. أخذ القيم من النموذج
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text.Trim();
            string role = hdnRole.Value;

            // ٢. التحقق من البيانات
            if (string.IsNullOrEmpty(fullName) || string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(phone) || string.IsNullOrEmpty(password))
            {
                ShowError("الرجاء تعبئة جميع الحقول");
                return;
            }

            // ٣. التحقق من تكرار الإيميل
            UserDAL dal = new UserDAL();
            if (dal.EmailExists(email))
            {
                ShowError("هذا البريد الإلكتروني مسجّل مسبقاً");
                return;
            }

            // ٤. حفظ المستخدم
            try
            {
                int newUserId = dal.Register(fullName, email, phone, password, role);

                if (newUserId > 0)
                {
                    Session["UserID"] = newUserId;
                    Session["UserName"] = fullName;
                    Session["UserRole"] = role;

                    if (role == "Owner")
                        Response.Redirect("Owner/Dashboard.aspx");
                    else
                        Response.Redirect("Home.aspx");
                }
                else
                {
                    ShowError("حدث خطأ في التسجيل، حاول مرة أخرى");
                }
            }
            catch (Exception ex)
            {
                ShowError("خطأ: " + ex.Message);
            }
        }

        private void ShowError(string message)
        {
            lblMsg.Text = message;
            lblMsg.Visible = true;
        }
    }
}
