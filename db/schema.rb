# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_10_02_143115) do
  # These are extensions that must be enabled in order to support this database
  enable_extension "pg_catalog.plpgsql"

  create_table "compute_instances", force: :cascade do |t|
    t.string "name"
    t.string "compute_ref"
    t.string "ovirt_ref"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "jobs", force: :cascade do |t|
    t.string "name"
    t.string "phase"
    t.string "status"
    t.string "type"
    t.string "action"
    t.integer "instance_id"
    t.string "instance_type"
    t.bigint "user_id", null: false
    t.bigint "namespace_id", null: false
    t.bigint "storage_id", null: false
    t.bigint "provider_id", null: false
    t.bigint "schedule_id"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["namespace_id"], name: "index_jobs_on_namespace_id"
    t.index ["provider_id"], name: "index_jobs_on_provider_id"
    t.index ["schedule_id"], name: "index_jobs_on_schedule_id"
    t.index ["storage_id"], name: "index_jobs_on_storage_id"
    t.index ["user_id"], name: "index_jobs_on_user_id"
  end

  create_table "namespaces", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "providers", force: :cascade do |t|
    t.string "name"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "quotas", force: :cascade do |t|
    t.bigint "namespace_id"
    t.string "kind"
    t.string "metric"
    t.float "value"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["namespace_id"], name: "index_quotas_on_namespace_id"
  end

  create_table "schedules", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.datetime "run_at", precision: nil
    t.integer "repeat"
    t.boolean "enabled", default: true, null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.bigint "namespace_id", null: false
    t.bigint "user_id", null: false
    t.bigint "template_job_id"
    t.index ["namespace_id"], name: "index_schedules_on_namespace_id"
    t.index ["user_id"], name: "index_schedules_on_user_id"
  end

  create_table "storages", force: :cascade do |t|
    t.string "name"
    t.string "description"
    t.string "storage_type"
    t.string "local_path"
    t.string "s3_endpoint"
    t.string "s3_bucket"
    t.string "s3_access_key"
    t.string "s3_secret_key"
    t.string "s3_region"
    t.bigint "namespace_id", null: false
    t.bigint "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["namespace_id"], name: "index_storages_on_namespace_id"
    t.index ["user_id"], name: "index_storages_on_user_id"
  end

  create_table "users", force: :cascade do |t|
    t.string "username"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  add_foreign_key "jobs", "namespaces"
  add_foreign_key "jobs", "providers"
  add_foreign_key "jobs", "schedules"
  add_foreign_key "jobs", "storages"
  add_foreign_key "jobs", "users"
  add_foreign_key "quotas", "namespaces"
  add_foreign_key "schedules", "namespaces"
  add_foreign_key "schedules", "users"
  add_foreign_key "storages", "namespaces"
  add_foreign_key "storages", "users"
end
