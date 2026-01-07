function aws-login-deployment
    argparse r/role d/duration -- $argv
    or return

    set drole "arn:aws:iam::xxx:role/deployment_role"
    set dduration 900

    if set -ql _flag_role
        set drole _flag_role
    end

    if set -ql _flag_duration
        set dduration _flag_duration
    end

    echo "Using role - $drole"

    set output (aws sts assume-role --role-arn $drole --role-session-name "deployment" --duration-seconds $dduration)
    # echo $output

    set keyid (echo "$output" | jq -r '.Credentials''.AccessKeyId')
    set secret (echo "$output" | jq -r '.Credentials''.SecretAccessKey')
    set token (echo "$output" | jq -r '.Credentials''.SessionToken')

    set -gx AWS_ACCESS_KEY_ID "$keyid"
    set -gx AWS_SECRET_ACCESS_KEY "$secret"
    set -gx AWS_SESSION_TOKEN "$token"
end
