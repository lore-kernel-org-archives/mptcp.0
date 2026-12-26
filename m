Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249031;
	b=KYavGnoljZIZxJwpX3Bi+Ls+C6eaG2pzyJt9fGBVZc1rCEB7tpf+7jmmR+u8YlQCs2Gf
	 FPeLct61TIvjYcdGqgh8/5zt5Rp/jIbCycNbQ7MOJ6EwpWbH0GAvCRCFAaV/ZRSRRn+lF
	 2gb4eE4r602nwj72eUSmEzaF/q4qOTr5VgtR2m2EYg6f42LR/DqBdCnYxwmcdpCkfbm3v
	 YkoMa4rGLlPRkLGolWw1hT1p8l1dlfS7948NC/rGSSkSwfK7toayutKik7odnzLFxR+Yr
	 04rK5Ueb/u4I7hyB7F04Ywifxqg67ag4wTIAr1xzKxkepBIDzwFVtjtliiWAdpxw87A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249031;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ppudbqit2d/sikC24f9FVmU2ZwHT4hm2bzXLE2GqtrM=;
	b=aStmR8lAvdzkXc5UaBev/jY5kpKSFVHPSc2zMdgLLiKRQ5C+LOB3aYPVxh0pM+RI51zI
	 cXe5WUNv7XZGQQR1pYlMxa8MD3EEH0EK/RSND3jWD7poMI39N63hoyAaBBPkVUhEJSjtZ
	 cvjb5dD7uQo87CHkk22OlSN7aFpEy+CAsSQriunC4YnyPIUYH6fLoNSIXFlXOtJsfim9v
	 5mwaekZX2Njwwmh746H7J+XdXgVNi7LVDBW7BTu0rpReWqKtvC/HMwQtNaQNBXTVszR6s
	 Rfx97wl601eCPIWluRGUGqWu8ORNQtc0RcbMxvPXhuV/o9eTnFsTcEabzv5x7i2bd7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUR31aVE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DED72606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TUR31aVE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 38DEB1F000E4;
	Sat, 26 Dec 2026 01:37:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249031;
	bh=ppudbqit2d/sikC24f9FVmU2ZwHT4hm2bzXLE2GqtrM=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=TUR31aVEWbI7NAaQ9fb8/XO6cyk4wm+SmmlTkC8K+Yl4XqiD6JFxPoSta7/qEyhhc
	 wkiaM9hRQyMkBS5EDpl/XEHq6IgPyFng/mrPFwqF9QfCjHmDcojy8U/c/ZzoPtK01n
	 wjMAMAtnG6paufObnEoQDxcnG1AQpt7SXX+qHT5/vcivNs1YpGiNv75fLxU5Flwk/h
	 3RxrsE+LIsr3okKU2cpXvE+mE13iJB5W1Zc/1W10E+S3pRjwOCec1lGSPCSjL7j1rJ
	 PBickVNfGGbvjalE6tMvm6wKYvCziqObAFe3ZemUB/wOSjo4RCN6t80fojkxWSl4i9
	 jlzuqNL+Gz/eQ==
Subject: Re: [PATCH mptcp-next mptcp-net v9 15/19] selftests: mptcp:
 pm_nl_ctl: report dump errors
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:10 +0000
Message-ID: <179824903080.3131.14367101875162202706@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-15-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-15-b2d3d2611e5b@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 2 (1) · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The fix does not cover all invalid tokens and wrong arguments
  to 'dump'.
- [Medium] The new NLMSG_DONE check in do_nl_req()
  (tools/testing/selftests/net/mptcp/pm_nl_ctl.c:235-251) only sees the…
- [Low] The new line 'int dump_err = *(int *)NLMSG_DATA(nh);' in
  do_nl_req() (tools/testing/selftests/net/mptcp/pm_nl_ctl.c:243) reads…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but a large
  address dump is silently truncated and reported as successful.
- [Low] This problem wasn't introduced by this patch, but the usage text
  printed by syntax()…

--

selftests: mptcp: pm_nl_ctl: report dump errors

This commit makes do_nl_req() in pm_nl_ctl check the error code carried by
the NLMSG_DONE message, so that a failing dump is reported and the tool exits
with an error. It also changes syntax() to exit with 1 instead of 0, so that
wrong arguments are no longer seen as a success.

> diff --git a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> index 36a6d39b31bbf..823b17a1b56c2 100644
> --- a/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> +++ b/tools/testing/selftests/net/mptcp/pm_nl_ctl.c
> @@ -42,7 +42,7 @@ static void syntax(char *argv[])
>  	fprintf(stderr, "\tlimits [<rcv addr max> <subflow max>]\n");
>  	fprintf(stderr, "\tevents\n");
>  	fprintf(stderr, "\tlisten <local-ip> <local-port>\n");
> -	exit(0);
> +	exit(1);

[Severity: Low]
This isn't a bug introduced by this patch, but could the usage text printed
by syntax() in pm_nl_ctl.c be aligned with the command handlers?

It currently has:

	fprintf(stderr, "\tget <id>\n");
	...
	fprintf(stderr, "\tdump\n");

while get_addr() and dump_addrs() both accept an optional "token <token>",
and mptcp_join.sh uses these forms. The first usage line also lists an
"accept" sub-command that main() does not implement.

With this patch, "pm_nl_ctl dump token" without a value fails with a usage
message that does not mention the token argument.

>  }
>  
>  static int init_genl_req(char *data, int family, int cmd, int version)
> @@ -239,8 +239,16 @@ static int do_nl_req(int fd, struct nlmsghdr *nh, int len, int max)
>  	rem = ret;

[Severity: Medium]
This is a pre-existing issue, but can a dump of 17 or more addresses be
silently truncated here and still be reported as successful?

dump_addrs() in pm_nl_ctl.c passes a 1044-byte buffer to do_nl_req():

	char data[NLMSG_ALIGN(sizeof(struct nlmsghdr)) +
		  NLMSG_ALIGN(sizeof(struct genlmsghdr)) +
		  1024];

Each IPv4 address reply takes at least 64 bytes, so only 16 complete replies
fit, while netlink_dump() can queue more than that in one skb.

netlink_recvmsg() then copies what fits and drops the rest of the datagram.
As recv() is called with flags set to 0, the tool cannot see MSG_TRUNC:

	ret = recv(fd, data, max, 0);

NLMSG_OK() stops at the incomplete message, and the tool prints a partial
list and exits with 0.

Would a larger buffer, or a check for truncation, make sense here?

>  	/* Beware: the NLMSG_NEXT macro updates the 'rem' argument */
>  	for (; NLMSG_OK(nh, rem); nh = NLMSG_NEXT(nh, rem)) {
> -		if (nh->nlmsg_type == NLMSG_DONE)
> +		if (nh->nlmsg_type == NLMSG_DONE) {

[Severity: Medium]
Is the dump error still missed when NLMSG_DONE is not in the first datagram?
do_nl_req() in pm_nl_ctl.c calls recv() only once.

Both mptcp_userspace_pm_dump_addr() and mptcp_pm_nl_dump_addr() return
msg->len, which is positive for any non-empty list. In that case,
netlink_dump() sends the skb without NLMSG_DONE, and the status goes in a
later datagram:

net/netlink/af_netlink.c:netlink_dump() {
	...
	if (nlk->dump_done_errno > 0 ||
	    skb_tailroom(skb) < nlmsg_total_size(sizeof(nlk->dump_done_errno))) {
	...
}

mptcp_userspace_pm_dump_addr() looks up the token again on each pass. If the
connection goes away after the first pass, the next one returns -EINVAL, but
that datagram is never read and the tool exits with 0. The same applies to
any addresses returned by a later pass.

An invalid non-zero token or an empty list is handled, because NLMSG_DONE is
then in the first datagram.

For NLM_F_DUMP requests, should the receive path loop until NLMSG_DONE or
NLMSG_ERROR, as shown in Documentation/userspace-api/netlink/intro.rst?

> +			int dump_err = *(int *)NLMSG_DATA(nh);

[Severity: Low]
Could this read in do_nl_req() use memcpy() instead of a cast pointer?

The callers in pm_nl_ctl.c declare the buffer as char data[...], and the
MPTCP selftests Makefile builds with -O2 and without -fno-strict-aliasing, so
this is formally type punning under strict aliasing. No miscompilation has
been observed.

Something like this would also match nl_error(), print_addr() and
print_limits():

	memcpy(&dump_err, NLMSG_DATA(nh), sizeof(dump_err));

> +
> +			if (dump_err) {
> +				fprintf(stderr, "netlink dump error %d (%s)\n",
> +					dump_err, strerror(-dump_err));
> +				err = 1;
> +			}

[Severity: Medium]
Are there still invalid tokens and wrong arguments that bypass this check?
dump_addrs() in pm_nl_ctl.c only validates the number of arguments:

	if (argc != 2 && argc != 4)
		syntax(argv);

	if (argc == 4 && !strcmp(argv[2], "token"))
		token = strtoul(argv[3], NULL, 10);

With any of these commands, token stays at 0:

	pm_nl_ctl dump token 0
	pm_nl_ctl dump token foo
	pm_nl_ctl dump <wrong-keyword> <value>

The later "if (token)" then skips MPTCP_PM_ATTR_TOKEN, and
mptcp_pm_dump_addr() dumps the in-kernel endpoints instead of the addresses
of the requested connection:

net/mptcp/pm_netlink.c:mptcp_pm_dump_addr() {
	...
	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);
	return mptcp_pm_nl_dump_addr(msg, cb);
}

If no endpoints are configured, NLMSG_DONE carries 0, nothing is printed and
the tool exits with 0. That looks like the false success described in the
commit message.

The in-tree caller, userspace_pm_dump() in mptcp_join.sh, is covered: an
empty $tk gives a wrong argument count, which now fails via syntax().

Would it make sense to reject an unknown keyword, and a token that is zero or
cannot be parsed? The kernel never allocates token 0. get_addr() has the same
parsing pattern.

>  			break;
> +		}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
