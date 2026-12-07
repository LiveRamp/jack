require File.expand_path(File.dirname(__FILE__) + "/spec_helper.rb")

describe DatabaseDefn do
  it "should include all tables by default" do
    database = DatabaseDefn.new({})
    expect(database.ignored_tables).to be_empty

    database = DatabaseDefn.new({'ignored_tables' => ''})
    expect(database.ignored_tables).to be_empty
  end

  it "should ignore specified tables" do
    database = DatabaseDefn.new({'ignored_tables' => 'table_1 table_2'})
    expect(database.ignored_tables).to eq ['table_1', 'table_2']
  end

  it "should include all columns by default" do
    database = DatabaseDefn.new({})
    expect(database.ignored_columns).to be_empty

    database = DatabaseDefn.new({'ignored_columns' => ''})
    expect(database.ignored_columns).to be_empty
  end

  it "should ignore specified columns" do
    database = DatabaseDefn.new({'ignored_columns' => 'table_1.column_1 table_2.column_2'})
    expect(database.ignored_columns).to eq ['table_1.column_1', 'table_2.column_2']
  end

  it "should reject ignored_columns written as a YAML list instead of silently ignoring it" do
    expect { DatabaseDefn.new({'ignored_columns' => ['table_1.column_1']}) }
      .to raise_error(ArgumentError, /ignored_columns must be a whitespace-separated string/)
  end
end
