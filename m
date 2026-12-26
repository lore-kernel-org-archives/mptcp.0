Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249023;
	b=lgQhsJWTd5FXBCAuXHTLsqeN2idXSwFzy7/+3al3XGUQs0/ASwQMjsPsYYsx5x1ji+Mo
	 bF2/AkuW5lwromxQ8kYtg/oDt2zkZUp8n8waUG8S3cWd1TKM3zo+wXXVl7+ecVE0eevkN
	 CpaERAGgOWkcSP/hOmt1uXux4naOSqmSq5aswtxGoCjfutC31QUkZrJ01ENV5SX1GWgUe
	 tdUaLGEDMP2RcohgL7o7B89D2bZYpoespOGBgij7PmkGjpAYS1DvBxyYBeC02HXE80WVX
	 y6vJXO02wWwJdjKP6C8kbHOtX35DopgtpSrnVLXt+Msk1Dmv1cgNpYpN7URM7QBuFBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249023;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=Ub5nI9ooyezSEx0V7kmAB1X//bAZE1CpN1LS6rwj/zY=;
	b=cKC0v5GCVkRe21sgHNa9JyOqPiO1Kid1cGPt7yHIazdKQRClJGxDIQpB/PAvCRDJFZmG
	 EzRKELfxl2BZ5UrZwoti8Y7MTm2stK7Vf5EKD347VK7Cd9H9WJg4w5i3wFuHt4AWCD4Uf
	 56xfhJhVb1r6OKso9DOnNYnFdhqbjsHsSe/r1kEItud0DDoGYITBNKmsL62raUC7VtVpV
	 TC34cvZ/orO80HoMBgAJu8Quo0YOy/V51/fEO30wNKtQEakN+QpFkTBP0A135A8UXMgjS
	 fNaUEbyqRRFRwI2IodyIbpPm9gxsW0kZGsDPktEDvPli7vWktuBQNhp9Q29jU0UDCHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsOmhYPE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0111606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dsOmhYPE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 074A21F000D9;
	Sat, 26 Dec 2026 01:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249023;
	bh=Ub5nI9ooyezSEx0V7kmAB1X//bAZE1CpN1LS6rwj/zY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=dsOmhYPEpx+IfMCEG3dq7QvAETsi5Kro9m9NFI2eJogVv9/SDc+iUoF9tMsKmN0Xz
	 WyFefwVbFnKy98MeLITfMDvzwSdDR7RySNp+k1IrsyQ3nS57XlBF1dVKpEbYRIH/gH
	 /i1dOCAUO+hpi3633TjrmVXPpZnBaskBHIZwtFkpk/qZBB/WSefMe+doq8ZWrP625Y
	 oIUoTTPL3ruFYo/6Vj+E5mrqPKd+3UqyAF6ffernEX61Uc0YtyFKyHjRDbiRs/lioF
	 zY0UpriDNdLY+ECZUS2+sSzqyfQERG+vZq7kzODK8E8SMOG6Cm1NUdsl/LdXSC8jsi
	 wnz9BEUB636xA==
Subject:
 Re: [PATCH mptcp-net v9 03/19] mptcp: pm: userspace: don't dump initial ID0
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:02 +0000
Message-ID: <179824902257.3131.5515011914523750180@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-3-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-3-b2d3d2611e5b@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 (1) · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] At this commit, the 'userspace pm create id 0 subflow' subtest
  in userspace_tests()…

Pre-existing issues:
- [Medium] This problem wasn't introduced by this patch, but at this
  commit mptcp_pm_nl_remove_doit() (net/mptcp/pm_userspace.c:365-372)…
- [Low] This problem wasn't introduced by this patch, but the get-addr
  operation in Documentation/netlink/specs/mptcp_pm.yaml (lines 296-311)…

--

mptcp: pm: userspace: don't dump initial ID0

This commit makes the userspace PM address dump skip all ID0 entries without
a specific port, because the initial ID0 address is now present in the local
address list from the creation of the connection. These entries can still be
retrieved by explicitly asking for the ID 0.

> diff --git a/net/mptcp/pm_userspace.c b/net/mptcp/pm_userspace.c
> index 621e8d0f867d8..786aacecfc820 100644
> --- a/net/mptcp/pm_userspace.c
> +++ b/net/mptcp/pm_userspace.c
> @@ -681,7 +681,7 @@ int mptcp_userspace_pm_dump_addr(struct sk_buff *msg,
>  	lock_sock(sk);
>  	spin_lock_bh(&msk->pm.lock);
>  	mptcp_for_each_userspace_pm_addr(msk, entry) {
> -		if (test_bit(entry->addr.id, bitmap->map))
> +		if (is_init_id0(entry) || test_bit(entry->addr.id, bitmap->map))

[Severity: Medium]
Will the "userspace pm create id 0 subflow" subtest fail at this commit?

userspace_tests() in tools/testing/selftests/net/mptcp/mptcp_join.sh still
expects the ID0 entry to be in the dump:

	userspace_pm_add_sf $ns2 10.0.3.2 0
	wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
	userspace_pm_chk_dump_addr "${ns2}" \
		"id 0 flags subflow 10.0.3.2" "id 0 subflow"

mptcp_pm_nl_subflow_create_doit() clears the port of such an entry:

	if (!entry.addr.id)
		entry.addr.port = 0;

The entry then always satisfies is_init_id0(), and is skipped by the new
condition in mptcp_userspace_pm_dump_addr().

The subtest also looks broken since the parent patch, "mptcp: pm: userspace:
properly handle the ID0 case". The initial address 10.0.1.2 already owns ID0,
so mptcp_userspace_pm_append_new_local_addr() returns -EINVAL for 10.0.3.2
with ID 0.

The next patch in the series, "selftests: mptcp: join: new ID0 subflow from
the right IP", fixes the test, and the patch notes mention this adaptation.
The mismatch is then only visible when running the selftests at these
intermediate commits, e.g. during a bisection or with a partial backport.

Could the selftest be adapted at the same time as the kernel behaviour, or is
this intermediate failure acceptable?

>  			continue;
>  
>  		if (mptcp_pm_genl_fill_addr(msg, cb, entry) < 0)

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but should the
Netlink spec mention that a token can be used with a get-addr dump?

mptcp_pm_dump_addr() in net/mptcp/pm_netlink.c uses the token from the dump
request to reach this function:

	if (info->attrs[MPTCP_PM_ATTR_TOKEN])
		return mptcp_userspace_pm_dump_addr(msg, cb);

In Documentation/netlink/specs/mptcp_pm.yaml, the token is only listed for the
do request of get-addr, while the dump section only has a reply:

      dump:
        reply:
          attributes:
            - addr

A client building a get-addr dump request from the spec then has no indication
that the per-connection dump exists. The kernel itself accepts the attribute,
because doit and dumpit share mptcp_pm_get_addr_nl_policy.

The patch notes already acknowledge this gap, and say that adding the
attribute changes the generated policies. Could this be done in a separate
patch?

[Severity: Medium]
This isn't a bug introduced by this patch, but is local_addr_used left too
high when an entry from this list is removed with MPTCP_PM_CMD_REMOVE?

mptcp_userspace_pm_append_new_local_addr() increments the counter for each new
entry, and mptcp_userspace_pm_delete_local_addr() decrements it.

At this commit, mptcp_pm_nl_remove_doit() in net/mptcp/pm_userspace.c unlinks
and frees the entry without updating the counter:

	list_del_rcu(&match->list);
	spin_unlock_bh(&msk->pm.lock);

	mptcp_userspace_pm_remove_addr_entry(msk, match);

	release_sock(sk);

	kfree_rcu_mightsleep(match);

Each MPTCP_PM_CMD_ANNOUNCE followed by MPTCP_PM_CMD_REMOVE for a non-zero ID
on the same connection then leaves the counter one too high. This u8 counter
is exposed to userspace via mptcpi_local_addr_used, and can eventually wrap.

This is fixed later in the series by "mptcp: pm: userspace: decrement
local_addr_used when remove".

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
