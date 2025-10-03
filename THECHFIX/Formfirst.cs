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
    public partial class Formfirst : Form
    {
        public Formfirst()
        {
            InitializeComponent();
        }

        private void button1_Click(object sender, EventArgs e)
        {
            Adminlogin nextForm = new Adminlogin();

                // Show the new form
                nextForm.Show();

                // Optionally hide or close the current form
                this.Hide(); 

        }

        private void button2_Click(object sender, EventArgs e)
        {
            Form1 nextForm = new Form1();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();


        }
    }
}
