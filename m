Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249024;
	b=CGq+9kfPPUoGa98uNqMhIc7OgNiHH9dPwA7Jc7Od2jegIhQc4DCj6d+TdMTd/HBRzHbe
	 5NhR7DJhiIZXwmmVrMeDKnbWRsG4za6DPYRDDbgX7tIyved3jDP3oYCFyyEmJ3WtIvys6
	 E1ANcDMZZNt86nNTzaBZCEdCCvthgM9KxmCdpxMqYqQSlJ0E6BqGU+gEnlHgKibjgTUuI
	 9uQ3YUPYLlZfEuis7FwLlkefyakuNAlFTWOm79KOeqlrUo6ddqnCnr11I6NIdZB27au3H
	 8hpejb8Pi3i3V8Q0ikXwW3S5rR6Slwnx6m52EteqyrjbF59L09DTk1d9SblAv4nZ7OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249024;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=jpwrdWgsbMjOonzQAHbLDokzYzXFrQ0Y94h9SZZD5SQ=;
	b=nQlwa8PDitoaEvSu4Gx5B96k4Jw9UTykMDsItsWglgOi3i/qQtv2cbTe+POLRaZFa15P
	 vPo5n0USDkh0Jv9m3YtMZpxK3TujRX8FTVFsvJEUIIGQPUJM1UfK8M28PI7FAFISl3jNX
	 HTYMuyYT/vykeWW0XT/25+BdJwtiEsHQEyw6WsVlC2roLZmuPnNB9XOyPgn7oWRSC/kJB
	 GhTQYIY8I0Sx/MF/zZm48FS1/sDWhBYb39IUwx+ezgGsM99XpD019v5fSx9HnFuEqy4t8
	 OW8JTOyaNYLyD+odlQwiFphrKPuN2OUV/a0dcc+devl3hMa2wCYMmGq2K/Rpz4/sysQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDnboFVl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67C90606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IDnboFVl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED131F000D9;
	Sat, 26 Dec 2026 01:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249024;
	bh=jpwrdWgsbMjOonzQAHbLDokzYzXFrQ0Y94h9SZZD5SQ=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=IDnboFVlO5jc39mKq/XGbQSMJIzpmlXBi5q4axPkQm67qrYEffcbUU/VfSfsirtE+
	 DOYP0PKdjB46tJUNdsb3FkXkwM4BScDoeOxFxa0OrPABkV6yLDs5DebE6SMFfYcPEn
	 cMJSPIZiZRmbv8urxO4QRpUy1CuWKdhrjQinWg1TKoLB7B5ogKBq/U8TT9TEvNmoRx
	 7RefJ2ACQp6ndZLZwys3d2q8XmYTqsGjsZMuRzQ5Q+ivg9nkhpq7TqK4Ti/KH+mFfn
	 AVcLcHXRhRjk1AO5WBiok9Lq9GKNs8x0fA/VpcI+WozOtWzEoyD9Ap+VY1df53PTfp
	 KMpQVN/soakxg==
Subject: Re: [PATCH mptcp-net v9 04/19] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:03 +0000
Message-ID: <179824902341.3131.6321967748178207440@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-4-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-4-b2d3d2611e5b@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the new check `userspace_pm_chk_dump_addr
  "${ns2}" "" "id 0 subflow"` in userspace_tests()…

--

selftests: mptcp: join: new ID0 subflow from the right IP

This commit changes the userspace PM "id 0 subflow" selftest to create the
subflow from the initial IP address, and checks that creating it from another
IP address is rejected. It also expects an empty address dump, because the
initial ID0 address is no longer dumped.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..04011c6ae9888 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4214,10 +4214,16 @@ userspace_tests()

[ ... ]

> +		userspace_pm_add_sf $ns2 10.0.1.2 0
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
> -		userspace_pm_chk_dump_addr "${ns2}" \
> -			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"

[Severity: Medium]
Can this check in userspace_tests() pass when the dump itself fails? The
expected output is now an empty string, and at this commit a failed dump also
seems to print nothing on stdout and exit with 0.

If the token is invalid, the socket lookup fails and the dump callback returns
-EINVAL:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_dump_addr() {
	...
	msk = mptcp_userspace_pm_get_sock(info);
	if (!msk)
		return ret;
	...
}

netlink_dump_done() then puts that error in the NLMSG_DONE payload, but
do_nl_req() stops there without reading it:

tools/testing/selftests/net/mptcp/pm_nl_ctl.c:do_nl_req() {
	...
		if (nh->nlmsg_type == NLMSG_DONE)
			break;
	...
}

After that, dump_addrs() returns 0 with no address printed.

An empty token looks like it gives the same result. userspace_pm_dump() in
mptcp_join.sh expands it unquoted:

	ip netns exec $1 ./pm_nl_ctl dump token $tk

The argument count is then wrong, so dump_addrs() calls syntax(), which prints
to stderr and calls exit(0).

This appears to be resolved later in the series by the commit "selftests:
mptcp: pm_nl_ctl: report dump errors", where do_nl_req() checks the error in
NLMSG_DONE. By the end of the series, syntax() also calls exit(1), so both
cases make the check fail.

Would it make sense to move those pm_nl_ctl changes before this patch, so that
the empty dump check is reliable from this commit on?

>  		chk_join_nr 1 1 1
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
