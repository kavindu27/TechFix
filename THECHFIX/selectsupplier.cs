using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace THECHFIX
{
    public partial class selectsupplier : Form
    {
        public selectsupplier()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {

            SupplierDashboard nextForm = new SupplierDashboard();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }

        private void button2_Click(object sender, EventArgs e)
        {

            supliersform nextForm = new supliersform();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }

        private void button3_Click(object sender, EventArgs e)
        {
            Adminlogin nextForm = new Adminlogin();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();

        }
    }
}
