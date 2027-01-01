Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802255;
	b=dzjY7Nrq4DC5m0UFkrOZCKIGDVkoaSOFYMG3+77twYaHWDrFrnJ4NI+pon/hSbgnKWXj
	 ieRokG/X9ws37mw2HefP8tO9PXuJdgVof1Cl63xULWHqJVb+qjUG5JpA/ba8K6G2HGsWD
	 mOW33Rt2OL4TO9I379CnAJbyllZAoqBJZBob6Yv85XnAg77CvpXh4EPabW31ndjRx1LjZ
	 0SW31k4V3fTmfKhKfL04zgbJgbmPbUtu+fmkKFjZePy2Q5LTvHTDQKkvMqk4SfM9Jx0gr
	 Z3k/Wkmmghc/jNeDoYeR6cAvA8UMXdacmrNAz0/ruX/8ooJchO0RIx12DCkEoBTfEcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802255;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=7EjTd7BfXRt6mHUA1xvZ/V14kklCH90X1sE4uRhLkQI=;
	b=C4lULn7/y0aPEvNO6lnikM/CBcpE3ZuNnr3+rJWbrq53AHZmpv/ZLKd190am6VQjpQDZ
	 FJJ3Sjq1vzR4vaDBHkxM+Yr3MT9QOQGfjBGYAEteJJr7TPGYtzMeUm5QeOqPjBzlByln2
	 7Cw6AFLxYzsAxha+Rjd0FzLxogvldkexmMDBIasXwpXp4CpyZz0gegtqkFYEtBUz2o4Vg
	 x8E13ghBDyn5UQK+RSd9Sz113GF2uIPSTtudqVdM762hAI0BSVSvPu/Tzc5v+iMwRNQib
	 7t9V8pCrLEYbjDjGFrlMNKMux2kPo7bbeajuVjcBgtv/LQfFag1KZhA5w1Q+fwTg6gg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMSDUHTy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F8EF606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LMSDUHTy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CC39D1F000D4;
	Fri,  1 Jan 2027 11:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802255;
	bh=7EjTd7BfXRt6mHUA1xvZ/V14kklCH90X1sE4uRhLkQI=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=LMSDUHTy5C6GAU3YnU6dWKp2MfI5DdbcqEyQ5srI+EEUs5Yod1BiROhvWRq7Q9XAx
	 dpSYLgE3819jcTYmtz7tDSddsGLNO8BWIGavrY3qgDsmhuyFPrG+oVBE/tfcmZ2Vhs
	 VC0Ct8QdymrvUkgYeDjBzTO5CxHSyzw2rVtblXNFg/N4+4OlzuV26LYNb/BOe66drp
	 GzHQPa5rx8XdUt+Vi26gTYX9km3brORO8wrd6x0T97StcC7dcKiAnACo+QZa0RDiz5
	 U+sMLL/GGG/TS3lLCsgXP7dkMK1exo7PLrza6NVycff1vEYVP/glaGcHu3igD++TFI
	 1CpUCFI1Uq6QQ==
Subject: Re: [PATCH mptcp-next mptcp-net v11 17/21] selftests: mptcp:
 pm_nl_ctl: report dump errors
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:34 +0000
Message-ID: <179880225440.3131.12741298071286205884@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-17-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-17-22f201fcdea3@kernel.org>
X-sashiko-severity: High
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 2 · Medium: 0 (1) · Low: 0 (3)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] In tools/testing/selftests/net/mptcp/pm_nl_ctl.c, dump_addrs()
  and get_addr() still turn some wrong arguments or invalid tokens into…
- [High] In tools/testing/selftests/net/mptcp/pm_nl_ctl.c, do_nl_req()
  calls recv() once per request, so the new NLMSG_DONE check only sees…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a large
  address dump can be silently cut short within the first datagram.
- [Low] This problem wasn't introduced by this patch, but pm_nl_ctl never
  enables NETLINK_EXT_ACK on the netlink socket created in main()…
- [Low] This problem wasn't introduced by this patch, but the usage text
  in syntax() (tools/testing/selftests/net/mptcp/pm_nl_ctl.c), which…
- [Low] This problem wasn't introduced by this patch, but the comment in
  get_addr() (tools/testing/selftests/net/mptcp/pm_nl_ctl.c, line 1135)…

--

selftests: mptcp: pm_nl_ctl: report dump errors

This commit makes do_nl_req() read the error code carried by NLMSG_DONE, so
that a failing dump is printed and gives a non-zero exit code. It also makes
syntax() exit with 1 instead of 0, and documents the optional token argument
of the get and dump sub-commands.

> diff --git a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> index 36a6d39b31bbf..55ca903ce144e 100644
> --- a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> +++ b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> @@ -35,14 +35,14 @@ static void syntax(char *argv[])

[Severity: Low]
This is a pre-existing issue, but since the usage text in syntax() is being
corrected here, could the other mismatches with the parser be fixed too?

The first line lists an accept sub-command, but main() has no entry for it,
so it ends with the "unknown sub-command" error.

The add line documents the address last:

	add [flags signal|subflow|backup|fullmesh] [id <nr>] [dev <name>] <ip>

while add_addr() requires it first:

	if (inet_pton(AF_INET, argv[2], RTA_DATA(rta))) {

The laminar flag and the port option accepted by add_addr() are not
documented either.

[ ... ]
>  	fprintf(stderr, "\tdel <id> [<ip>]\n");
> -	fprintf(stderr, "\tget <id>\n");
> +	fprintf(stderr, "\tget <id> [token <token>]\n");

[Severity: Low]
This is a pre-existing issue, but should the comment in get_addr() be updated
to match this usage line?

	/* the only argument is the address id */
	if (argc != 3 && argc != 5)
		syntax(argv);

The code just below that comment accepts get <id> token <token>.

>  	fprintf(stderr, "\tset [<ip>] [id <nr>] flags [no]backup|[no]fullmesh [port <nr>] [token <token>] [rip <ip>] [rport <port>]\n");
>  	fprintf(stderr, "\tflush\n");
> -	fprintf(stderr, "\tdump\n");
> +	fprintf(stderr, "\tdump [token <token>]\n");

[Severity: High]
Can some wrong arguments or invalid tokens still look like a successful empty
dump after this change?

dump_addrs() only calls syntax() based on argc, and then does:

	if (argc == 4 && !strcmp(argv[2], "token"))
		token = strtoul(argv[3], NULL, 10);
	...
	if (token) {
		rta = (void *)(data + off);
		rta->rta_type = MPTCP_PM_ATTR_TOKEN;

With "dump tokn 1234", the unknown keyword is silently ignored. With
"dump token foo" or "dump token 0", the token is 0. In all these cases,
MPTCP_PM_ATTR_TOKEN is not sent.

The kernel then picks the other path manager in mptcp_pm_dump_addr():

	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);
	return mptcp_pm_nl_dump_addr(msg, cb);

If there are no in-kernel endpoints, NLMSG_DONE carries 0, nothing is
printed, and the exit code is 0. That is the symptom described in the commit
message for an invalid token and for wrong arguments.

get_addr() has the same parsing pattern, so a get for a specific connection
can become an in-kernel PM lookup.

The note below the --- line says that token values are not validated, but it
doesn't mention the ignored keyword.

Would it make sense to reject unknown keywords, like ann, rem, csf, dsf, set
and add already do, and to track whether a token was given separately from
its value being non-zero?

[ ... ]
> @@ -239,8 +239,17 @@ static int do_nl_req(int fd, struct nlmsghdr *nh, int len, int max)
>  	rem = ret;

[Severity: Medium]
This is a pre-existing issue, but can a large address dump be silently cut
short by the recv() just above this line?

	ret = recv(fd, data, max, 0);

dump_addrs() passes a 1044-byte buffer, and an IPv4 entry without an ifindex
takes 64 bytes. With 17 or more IPv4 addresses, the kernel can queue a
datagram of at least 1088 bytes.

netlink_recvmsg() then copies 1044 bytes and discards the rest. The flags
argument is 0, so do_nl_req() doesn't see the truncation. NLMSG_OK() stops at
the incomplete 17th message, and the tool prints a partial list and exits
with 0.

Reading more datagrams would not recover the discarded part. Could a larger
buffer or a truncation check be used here?

>  	/* Beware: the NLMSG_NEXT macro updates the 'rem' argument */
>  	for (; NLMSG_OK(nh, rem); nh = NLMSG_NEXT(nh, rem)) {
> -		if (nh->nlmsg_type == NLMSG_DONE)
> +		if (nh->nlmsg_type == NLMSG_DONE) {

[Severity: High]
Is this check reached when the dump fails after having returned at least one
address?

do_nl_req() calls recv() once per request, so only an NLMSG_DONE in the first
datagram is seen. When the dump callback returns a positive length,
netlink_dump() sends that datagram without NLMSG_DONE, and the callback is
run again later:

send()
  netlink_dump()
    mptcp_userspace_pm_dump_addr()    returns a positive length
                                      first datagram, no NLMSG_DONE

<the MPTCP connection goes away>

recv()
  netlink_recvmsg()                   copies the first datagram
    netlink_dump()
      mptcp_userspace_pm_dump_addr()  token lookup fails, -EINVAL
                                      second datagram, with NLMSG_DONE

The second datagram is never read, so dump_err is not evaluated. The tool
prints the addresses it received and exits with 0 for a dump that failed.

An error from the first callback is always in the first datagram, so a
kernel-reported failure with an empty list is handled correctly.

The note below the --- line lists the single read as a known limitation, but
the commit message doesn't limit its claim about reporting dump errors.

Could do_nl_req() keep receiving until NLMSG_DONE or NLMSG_ERROR for
NLM_F_DUMP requests, and process each datagram? Otherwise, could this
limitation be mentioned in the commit message?

> +			int dump_err;
> +
> +			memcpy(&dump_err, NLMSG_DATA(nh), sizeof(dump_err));
> +			if (dump_err) {
> +				fprintf(stderr, "netlink dump error %d (%s)\n",
> +					dump_err, strerror(-dump_err));

[Severity: Low]
This isn't a bug introduced by this patch, but could the extack message from
the kernel be printed here as well?

main() never enables NETLINK_EXT_ACK on the netlink socket, so the kernel
doesn't attach these messages. For a failing userspace PM dump,
mptcp_userspace_pm_get_sock() sets either "invalid token" or "userspace PM
not selected", but both are shown as:

	netlink dump error -22 (Invalid argument)

Setting the option would not be enough for nl_error(), because its parser
starts at the beginning of struct nlmsgerr instead of at the attributes that
follow it:

	struct rtattr *attrs = (struct rtattr *)NLMSG_DATA(nh);

> +				err = 1;
> +			}
>  			break;
> +		}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
