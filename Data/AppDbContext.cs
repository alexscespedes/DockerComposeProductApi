using System;
using DockerComposeProductApi.Models;
using Microsoft.EntityFrameworkCore;

namespace DockerComposeProductApi.Data;

public class AppDbContext : DbContext
{
    public AppDbContext(DbContextOptions<AppDbContext> options) : base(options)
    {
    }

    public DbSet<Product> Products { get; set; }
}
