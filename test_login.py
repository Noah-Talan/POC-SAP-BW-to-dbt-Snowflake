import os, sys, snowflake.connector
c = snowflake.connector.connect(
    account=os.environ["SNOWFLAKE_ACCOUNT"],
    user=os.environ["SNOWFLAKE_USER"],
    password=os.environ["SNOWFLAKE_PASSWORD"],
    passcode=sys.argv[1],
)
print(c.cursor().execute("select current_user()").fetchone())
