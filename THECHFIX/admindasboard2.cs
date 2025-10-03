using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;
using System.Data.SqlClient;

namespace THECHFIX
{
    public partial class admindasboard2 : Form
    {
        // Declare the connection string
        private string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\VSproject\TechFix\TechFix\App_Data\Techfix.mdf;Integrated Security=True;";
        public admindasboard2()
        {
            InitializeComponent();
        }
        private void LoadInventory()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Inventory1", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView1.DataSource = dt;
            }
        }
        private void button1_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "INSERT INTO Inventory1 (SupplierID, ItemName, Quantity, UnitPrice) VALUES (@SupplierID, @ItemName, @Quantity, @UnitPrice)";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SupplierID", int.Parse(txtSupplierID.Text)); // Ensure you have a txtSupplierID TextBox
                    cmd.Parameters.AddWithValue("@ItemName", txtItemName1.Text);
                    cmd.Parameters.AddWithValue("@Quantity", int.Parse(txtQuantity1.Text));
                    cmd.Parameters.AddWithValue("@UnitPrice", decimal.Parse(txtPrice1.Text));
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Item added successfully!");
                    LoadInventory();
                }
            }
        }

        private void textBox3_TextChanged(object sender, EventArgs e)
        {

        }

        private void button2_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "UPDATE Inventory1 SET SupplierID=@SupplierID, ItemName=@ItemName, Quantity=@Quantity, UnitPrice=@UnitPrice WHERE ItemID=@ItemId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ItemId", int.Parse(txtItemId1.Text));
                    cmd.Parameters.AddWithValue("@SupplierID", int.Parse(txtSupplierID.Text)); // Ensure you have a txtSupplierID TextBox
                    cmd.Parameters.AddWithValue("@ItemName", txtItemName1.Text);
                    cmd.Parameters.AddWithValue("@Quantity", int.Parse(txtQuantity1.Text));
                    cmd.Parameters.AddWithValue("@UnitPrice", decimal.Parse(txtPrice1.Text));
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Item updated successfully!");
                    LoadInventory();
                }
            }
        }

        private void button3_Click(object sender, EventArgs e)
        {

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "DELETE FROM Inventory1 WHERE ItemID=@ItemId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ItemId", int.Parse(txtItemId1.Text));
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Item deleted successfully!");
                    LoadInventory();
                }
            }
        }

        private void dataGridView1_CellContentClick(object sender, DataGridViewCellEventArgs e)
        {
            if (e.RowIndex >= 0)
            {
                DataGridViewRow row = dataGridView1.Rows[e.RowIndex];
                txtItemId1.Text = row.Cells["ItemID"].Value.ToString();
                txtSupplierID.Text = row.Cells["SupplierID"].Value.ToString(); // Ensure you have a txtSupplierID TextBox
                txtItemName1.Text = row.Cells["ItemName"].Value.ToString();
                txtQuantity1.Text = row.Cells["Quantity"].Value.ToString();
                txtPrice1.Text = row.Cells["UnitPrice"].Value.ToString(); // Change Price to UnitPrice

            }
        }

        private void button4_Click(object sender, EventArgs e)
        {
            supliersform nextForm = new supliersform();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }
    }
}
