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
    public partial class AdminDashboard : Form
    {
        // Declare the connection string
        private string connectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\VSproject\TechFix\TechFix\App_Data\Techfix.mdf;Integrated Security=True;";

        public AdminDashboard()
        {
            InitializeComponent();
            LoadInventory();
        }

        private void LoadInventory()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Inventory", conn);
                DataTable dt = new DataTable();
                da.Fill(dt);
                dataGridView2.DataSource = dt;
            }
        }

        private void button4_Click(object sender, EventArgs e)
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "INSERT INTO Inventory (SupplierID, ItemName, Quantity, UnitPrice) VALUES (@SupplierID, @ItemName, @Quantity, @UnitPrice)";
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

        private void button5_Click(object sender, EventArgs e)
        {
                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();
                    string query = "UPDATE Inventory SET SupplierID=@SupplierID, ItemName=@ItemName, Quantity=@Quantity, UnitPrice=@UnitPrice WHERE ItemID=@ItemId";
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

        private void button6_Click(object sender, EventArgs e)
        {
           
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                string query = "DELETE FROM Inventory WHERE ItemID=@ItemId";
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@ItemId", int.Parse(txtItemId1.Text));
                    cmd.ExecuteNonQuery();
                    MessageBox.Show("Item deleted successfully!");
                    LoadInventory();
                }
            }
          


        }

        private void dataGridView2_CellContentClick(object sender, DataGridViewCellEventArgs e)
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

        private void AdminDashboard_Load(object sender, EventArgs e)
        {

        }

        private void button7_Click(object sender, EventArgs e)
        {
            SupplierDashboard nextForm = new SupplierDashboard();

            // Show the new form
            nextForm.Show();

            // Optionally hide or close the current form
            this.Hide();
        }
    }
}

       