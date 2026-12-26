Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798249029;
	b=Sx2W6i5/VFW9DbSZZGQWeRAy+pWamfuCnBMprHiBhsj69XQewHJpyrKvZoNlMW/sRKc6
	 TN+Egr34aoheISUVT5XF2xAfGWz9ZjRpQegtCdflXcnKts0/asq2Orc2UgCTviZtK+EXu
	 owVW6jz7lVE5IDwx0b5Y8Xt30vlzFrQ9gDqmHa5IYGdWVg9nlXmfSqHiUPmiucoNxQ15t
	 XTUDJhhRINEvrE8HDudOONED+npv+AIe165T14y+WDWj3ljtBOpeYtl2Tmqjc2Yp1RbAN
	 W/lvUuK5fWBIVQJIknQ0QeIcqJ/Ny+lZO6u07ErsoTnwmSbSBxADsXRlGeu52+mbHMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798249029;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=G31JE2hNIhTVcJiMJ++jMI8edJRAoDXFvRkTG0Wuv/M=;
	b=BGDnui3ths9IhVHSvX0jFtrbGmVPzRMpPpHGYPqcYE0NoY4t8PmTBtKtGq50Ad7Y9yMj
	 4STI06NuUftJT/+83YGLxCNiKTu+2StHhYx7ruMO/cOGl/aJM39urmstJN729CoiVCVdx
	 nn5S6w+xzUakOOvqECIEzX1+UM6HAb6SG4WydBkAZVVh4uCZ5gkcqJL0hceNHY3Yru46Q
	 +IiAXq/fuV5lWtPKflVBt+0KWuefZjToCvmFOJKVnoO0u7JvOSKoJa60L0oGBP0Noxruq
	 OCH6xTrRiakpypg+3OYoH54epC9C5fqOV5crGpJf8HP+6ntPIkdRygLzAj6pQTdBNYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCsHCf1N;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55231606A31A
	for <mptcp@lists.linux.dev>; Sat, 26 Dec 2026 01:37:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UCsHCf1N
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7EED1F000DC;
	Sat, 26 Dec 2026 01:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798249029;
	bh=G31JE2hNIhTVcJiMJ++jMI8edJRAoDXFvRkTG0Wuv/M=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=UCsHCf1N6PwnD3VHeOFSId/KN9xYumNtLcKy4bmm3jBT1d+oLCritdVI3S/NGehqm
	 zwsGjD4O+LZEFsw6LZsqOYJZTsEOAp8pDds+rHuMLVz3BLZ9C7uu47a99Pu7iAkCd3
	 kiXP2i5cOHmAc2fOpH6FE/72aKWVuDfuOtdoapXhPA/QM/tjta5oP1EjmtnaReQYsJ
	 /WnSiF70jmyW4ruOKWkab/IyCyMwJNbVrbO59SdCmAVugw6s+QsdmzeB0+m2ViwgQt
	 d1cQzSGrg78qjz3kZ9e13MLDT/k0kNBA4XdVjLEPTqdsJJPNrY3i7dBavX8e5La9od
	 rlOETX6PtttVw==
Subject: Re: [PATCH mptcp-next mptcp-net v9 10/19] selftests: mptcp: join: fix
 userspace_pm_rm_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Sat, 26 Dec 2026 01:37:08 +0000
Message-ID: <179824902839.3131.3263802172889823933@kernel.org>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-10-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-10-b2d3d2611e5b@kernel.org>
X-sashiko-severity: Low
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

Thank you for your contribution! Sashiko AI review found more severe
issue(s) in other patches of this series. This mail is only an FYI, in case
you want to address the nit picks below when you respin.

Low priority / nit picks for your consideration:

- [Low] In the "userspace pm create destroy subflow" subtest of
  userspace_tests() (tools/testing/selftests/net/mptcp/mptcp_join.sh),…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the comments
  next to the new wait_event calls in userspace_tests()…

--

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This commit makes userspace_pm_rm_addr() wait for the RmAddr counter on the
receiver side, instead of on the sender side where it is never incremented.
It also adds explicit waits for the SUB_CLOSED events in the subtests that
relied on the previous timeout, and in two other subtests destroying a
subflow.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 04011c6ae9888..605991b908f6d 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4189,6 +4195,7 @@ userspace_tests()
>  			"subflow"
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1

[Severity: Low]
Is this event enough to guarantee that the ns1 subflow counters are up to
date in the "userspace pm create destroy subflow" subtest?

In userspace_tests(), this wait is the only synchronisation with ns1 before
these one-shot checks:

	chk_mptcp_info subflows 0 subflows 0
	chk_subflows_total 1 1

On the kernel side, the event is sent before the counter is decremented:

net/mptcp/protocol.c:mptcp_close_ssk() {
	...
	if (sk->sk_state == TCP_ESTABLISHED)
		mptcp_event(MPTCP_EVENT_SUB_CLOSED, msk, ssk, GFP_KERNEL);
	...
	mptcp_pm_subflow_check_next(msk, subflow);
	...
}

With the in-kernel PM used in ns1, the decrement of pm.extra_subflows is done
in mptcp_pm_subflow_check_next()->__mptcp_pm_close_subflow().

The reader is not serialised with the worker either, because the counter is
read before taking the msk socket lock, and then reused for the total:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
	...
	info->mptcpi_extra_subflows = READ_ONCE(msk->pm.extra_subflows);
	...
	slow = lock_sock_fast(sk);
	...
	info->mptcpi_subflows_total = info->mptcpi_extra_subflows +
		__mptcp_has_initial_subflow(msk);
	...
}

If the ns1 worker is preempted between the event and the decrement, and stays
preempted until the script queries ns1 with ss, could the test see 1 extra
subflow instead of 0, and a total of 2 instead of 1, and then fail?

The window is small, so this looks plausible only on a heavily loaded or
debug VM. Would it make sense to poll the subflows value itself, or to retry
the check?

>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
>  			"after rm_sf 20"
> @@ -4246,6 +4253,7 @@ userspace_tests()
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2
>  		userspace_pm_rm_sf $ns2 10.0.1.2
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
>  		# we don't look at the counter linked to the RM_ADDR but
>  		# to the one linked to the subflows that have been removed
>  		chk_rm_nr 0 1

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but does this
comment match what chk_rm_nr() does?

The comment says that the RM_ADDR counter is not looked at, but chk_rm_nr()
compares both counters with its arguments whenever they are available, and 0
is not a special case:

tools/testing/selftests/net/mptcp/mptcp_join.sh:chk_rm_nr() {
	...
	elif [ "$count" != "$rm_addr_nr" ]; then
		fail_test "got $count RM_ADDR[s] expected $rm_addr_nr"
	...
	elif [ "$count" != "$rm_subflow_nr" ]; then
		fail_test "got $count RM_SUBFLOW[s] expected $rm_subflow_nr"
	...
}

The "userspace pm send RM_ADDR for ID 0" subtest in userspace_tests() has the
same mismatch, for the counter linked to the removed subflows. There, invert
only swaps the namespaces:

	# we don't look at the counter linked to the subflows that
	# have been removed but to the one linked to the RM_ADDR
	chk_rm_nr 1 0 invert

The checks themselves look correct. Could the two comments say instead that
the other counter is expected to stay at 0?

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b%40kernel.org
