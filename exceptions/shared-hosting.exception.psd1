@{
    # Name of the exception, used for identification in reports and logs.
    Name = 'Shared hosting zones'

    # Enabled declarations contribute their keys to every Run; disabling a
    # declaration restores enforcement for its keys on the next Run.
    Enabled = $true

    # Derived wildcard recovery refuses known shared-hosting parents, and these
    # keys are also withheld explicitly as defense in depth. The LolRMM row
    # 'pdqinstallers.*.r2.cloudflarestorage.com' names one Cloudflare R2 bucket;
    # widening it would block every bucket in the zone. The LOTTunnels AWS SSM
    # rows ('ssm.*.amazonaws.com', 'ssmmessages.*.amazonaws.com', and
    # 'ec2messages.*.amazonaws.com') would widen to all of AWS.
    ExceptionKey = @(
        'domain:*.r2.cloudflarestorage.com'
        'domain:*.amazonaws.com'
    )
}
