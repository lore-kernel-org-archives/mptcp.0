Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104671;
	b=vWHgvMcJ7rDomx2vJPQIzUMEBxzR1Jp1pKif76K6F6AfgPcanopwgYuAnRYykJYNvha9
	 1PnBoN20wEq1BbUzGSkp7ax8WX7zOJX4sGtSmyg0fflXtMrwiXST5TD8SnHBGizKDhoQC
	 /txDS9ERnPDiSd4iyv1+JMqQQ9wH51tJUtZeWSr+YLXjcD+ne3Q7RYm3O4ZgVB10WOIs8
	 qPE4n0x63NkgcbGZ8H0zGBBqV69vDD1DH7CEE5BKuQ1vY/lAT11p5mRnDrcZ27tSP5G6w
	 BjCfbNppOo/R9G+xkJ5t8ZnX91Al0+69qmort7rVwJTkkvUehFkOZHboKsogd5Lgqzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104671;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ty4sF5m6QCQovn9i+s0jebjehmyT3Qg1NwyAhVBcVI8=;
	b=HaaCawG5UDSfPHKV5Ev2JVir8MebcdOTNxHXi9c9hIosct4TElllhXVXPFR6DijTO8ry
	 ZR/imQCgg5AeoPg9sQBg5m3PHBCtVWSDxFU1Dh38riY8zy43yfDWZjXGoRBSG+iSIaOPy
	 gADNuJ8Y/9mjh8NSYRr85BD2eqTf3DxmODYYxEp3Lcq/IiW2Iw0160ylApmyuq5I9i8y0
	 ARLGan8r0/+rGxTuQ2zvnxHuWcEZqo1Yw5XZclOdJp9GLUbT0Hu1t7M7zqTzz9QwpC8co
	 jGWt7w8cOswt39RDQwqbyzuoPx6JnrfmJqaciAPZi7NZeaXwfKf766sDEQ1DtoYtZWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arRh9scF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 984DA606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=arRh9scF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1C2E11F000DD;
	Thu, 24 Dec 2026 09:31:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104671;
	bh=ty4sF5m6QCQovn9i+s0jebjehmyT3Qg1NwyAhVBcVI8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=arRh9scFNpgQQOQzfBQRJ2klp7UpZmVjXd4W20eS2kiVLjpfOquZQsTE6ROg5mWXu
	 yLwbHXzwJp+3Og8jB8JmAHeoT7OagZEuqr3/Ytxo6EtxZ38e7P5R5xc7bNhRBkvMqd
	 tbXsI1PI1qX0VGwWKVawbUmWy2ZZvz4mIACUwUkcHJ37VOGC88Ly++84CMG+XjSp69
	 1lT0xtAABvOKNX5O31EIIzahTFzABXXScnq1cMsYacrEzt4aIZUUdsC/OoQScKSV7k
	 kJeJyEwYc9Zyljn+NRFzz2Vdy7iwijm6pANq8YoHN8w3Z6ymFNrEY2k/LtBSHx0Ixg
	 Yuz61CiIOi4+A==
Subject:
 Re: [PATCH mptcp-net v8 03/16] mptcp: pm: userspace: don't dump initial ID0
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:10 +0000
Message-ID: <179810467069.3131.6959510100839764858@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-3-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-3-4fe2ae8655ec@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the selftest "userspace pm create id 0
  subflow" in tools/testing/selftests/net/mptcp/mptcp_join.sh still…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the get-addr
  operation in Documentation/netlink/specs/mptcp_pm.yaml declares no…

--

mptcp: pm: userspace: don't dump initial ID0

This commit skips ID0 entries without a specific port when dumping the
userspace PM local address list, to keep the previous behaviour and be similar
to the in-kernel PM. This also applies to ID0 entries (re-)created by the
userspace daemon. Such entries can still be retrieved by explicitly asking for
ID 0.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 41e2be5468ab8..f651e636984d3 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -683,7 +683,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
>  	lock_sock(sk);
>  	spin_lock_bh(&msk->pm.lock);
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
> -		if (test_bit(entry->addr.id, bitmap->map))
> +		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))
>  			continue;

[Severity: Medium]
Will the "userspace pm create id 0 subflow" selftest fail when the tree is
stopped at this commit, for example during a bisection?

The subtest in tools/testing/selftests/net/mptcp/mptcp_join.sh still expects
the ID0 entry to be in the dump:

	userspace_pm_add_sf $ns2 10.0.3.2 0
	wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
	userspace_pm_chk_dump_addr "${ns2}" \
		"id 0 flags subflow 10.0.3.2" "id 0 subflow"

With this change, mptcp_userspace_pm_dump_addr() skips every entry matching
is_init_id0():

	return entry->addr.id == 0 && entry->addr.port == 0;

ID0 entries always have their port cleared, both in
mptcp_pm_userspace_created() and in mptcp_pm_nl_subflow_create_doit():

	/* The ID0 entry has no port: this one is only for the new subflow */
	if (!entry.addr.id)
		entry.addr.port = 0;

so the dump can no longer contain an "id 0" line.

The subtest looks to be already inconsistent after the preceding patch,
"mptcp: pm: userspace: properly handle the ID0 case", because 10.0.3.2 with
ID 0 is rejected once the initial address holds ID0.

The next patch in the series, "selftests: mptcp: join: new ID0 subflow from
the right IP", resolves this by creating the subflow from 10.0.1.2 and
expecting an empty dump.

Could the selftest update be ordered or combined with the kernel changes so
that the subtest matches the kernel behaviour at each step?

[Severity: Low]
This is a pre-existing issue and was not introduced by this patch, but should
the get-addr dump in Documentation/netlink/specs/mptcp_pm.yaml declare the
token request attribute?

The spec only lists a reply for the dump form:

	dump:
	  reply:
	    attributes:
	      - addr

while mptcp_pm_dump_addr() in net/mptcp/pm_netlink.c uses the token from the
dump request to reach the function modified here:

	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);
	return mptcp_pm_nl_dump_addr(msg, cb);

The in-tree client also sends this attribute, in dump_addrs() from
tools/testing/selftests/net/mptcp/pm_nl_ctl.c:

	rta->rta_type = MPTCP_PM_ATTR_TOKEN;

The kernel accepts and validates the attribute for the dump, so there is no
runtime effect, but a client built from the spec alone would not know how to
request the per-connection userspace PM dump.

>  
>  		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
