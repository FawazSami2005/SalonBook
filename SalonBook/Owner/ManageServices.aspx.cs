using System;
using System.Data;
using System.Web.UI.WebControls;

namespace SalonBook.Owner
{
    public partial class ManageServices : System.Web.UI.Page
    {
        private int salonId = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            // التحقق من تسجيل الدخول
            if (Session["UserID"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            // التحقق من الدور
            if (Session["UserRole"].ToString() != "Owner")
            {
                Response.Redirect("~/Home.aspx");
                return;
            }

            // جلب SalonID
            int ownerId = (int)Session["UserID"];
            UserDAL userDal = new UserDAL();
            salonId = userDal.GetSalonIdByOwner(ownerId);

            if (salonId == 0)
            {
                ShowError("لا يوجد صالون مسجّل لحسابك");
                btnAdd.Enabled = false;
                return;
            }

            if (!IsPostBack)
            {
                LoadServices();
            }
        }

        private void LoadServices()
        {
            ServiceDAL dal = new ServiceDAL();
            DataTable dt = dal.GetServicesBySalon(salonId);

            gvServices.DataSource = dt;
            gvServices.DataBind();
        }

        protected void btnAdd_Click(object sender, EventArgs e)
        {
            try
            {
                string name = txtName.Text.Trim();
                string desc = txtDesc.Text.Trim();
                decimal price = decimal.Parse(txtPrice.Text.Trim());
                int duration = int.Parse(txtDuration.Text.Trim());

                if (price <= 0 || duration <= 0)
                {
                    ShowError("السعر والمدة يجب أن يكونا أكبر من صفر");
                    return;
                }

                ServiceDAL dal = new ServiceDAL();
                bool ok = dal.AddService(salonId, name, desc, price, duration);

                if (ok)
                {
                    ShowSuccess("تم إضافة الخدمة بنجاح ✓");
                    ClearForm();
                    LoadServices();
                }
                else
                {
                    ShowError("لم يتم إضافة الخدمة");
                }
            }
            catch (Exception ex)
            {
                ShowError("خطأ: " + ex.Message);
            }
        }

        protected void gvServices_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteService")
            {
                try
                {
                    int serviceId = int.Parse(e.CommandArgument.ToString());

                    ServiceDAL dal = new ServiceDAL();
                    bool ok = dal.DeleteService(serviceId);

                    if (ok)
                    {
                        ShowSuccess("تم حذف الخدمة بنجاح ✓");
                        LoadServices();
                    }
                    else
                    {
                        ShowError("لم يتم الحذف");
                    }
                }
                catch (Exception ex)
                {
                    ShowError("خطأ في الحذف: " + ex.Message);
                }
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        // ========== Helpers ==========
        private void ClearForm()
        {
            txtName.Text = "";
            txtDesc.Text = "";
            txtPrice.Text = "";
            txtDuration.Text = "";
        }

        private void ShowSuccess(string msg)
        {
            lblSuccess.Text = msg;
            lblSuccess.Visible = true;
            lblError.Visible = false;
        }

        private void ShowError(string msg)
        {
            lblError.Text = msg;
            lblError.Visible = true;
            lblSuccess.Visible = false;
        }
    }
}