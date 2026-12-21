Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797851855;
	b=ypRWNldYxKtvh2U4GiGGBpHY0FoGtkHBPb3Nblr+1Q9YdTyRbooKA8qlmS1aMTgjdYeA
	 2aAAGJpW5v0zfi6x2cvfITe4mH4kf2VmF6Q6byoXtVyheA8vnGdC4cVgyKVmbcO1L3qzw
	 v1oGEATf8p6sNgYo9nF9PchuawkwfE0esG9MVg3IMRUhpe/nTlYLTlyUfXSOUSFo/QlMI
	 poEG2lbzBHIBHdPiFngVkb2eDx9qGaJsVzGpUQRtnotLinAd8bBZtA4UATcnMh2PP0IZ5
	 MQ4hpgume55K1fK4dA1l6XtdsCNl34BhjpGF91IIemXk5gjLyXweYbkUZsGsmQkxK7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797851855;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rBhj2q3s+WHRJjuVvW1x0T10CLVgiqKVHpsMAFgjxD8=;
	b=h64FI2+Y3Tt/Mgpl098zS47wRS/vCENJzmfxhPbvwbuxldsIZqUzQCqYXKwHOlo0Sccp
	 0KgDm1UnLS8QbE1ujEAUi1ghfihUqea76dzB1ofITNOCi5PfV2lbmkPbGkYAbY5rBp5Io
	 mPDmZLlxPzbRiC1sKyCD19B+Ky8zPzFiqgLwlpPlncI2KTeocWx7bKoEHhf7xBfZSKEmT
	 /RaMfSJ0+DsLxxXlUtzHNXWQDQEjVtbdxEVRPnx/jk2O2DFPpsg4v0R112KRU+NZGflbu
	 5XnRDYrgyn9ppyzbVcEBc8ufbG2McCQHw4vavuoywPU9caI7jSlkHVRlH7F6vK2CUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeqB1Q9n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A63C606A31A
	for <mptcp@lists.linux.dev>; Mon, 21 Dec 2026 11:17:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OeqB1Q9n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DAE161F000D9;
	Mon, 21 Dec 2026 11:17:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797851855;
	bh=rBhj2q3s+WHRJjuVvW1x0T10CLVgiqKVHpsMAFgjxD8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=OeqB1Q9ngwp1vPAaL0Z5BnfIMnGsn2npJQ7yUJdcInLcnzzEmsIpLWNCp//TazZFp
	 AeQix9meJCuMIUe9i6KOak9tJFXAZ/pKBZ4ORrX67H4pAv7jI+oRoMJqHCCHd/fYB/
	 bbQ0CTv4rFFh2gkffZvoSSpQONRJURBZNBWq3bdGTzCUejKIf6jL37C2U1KOKRyUif
	 IKmCHgDuQIbILLJAzXj4qqis7v846x2oAmrAA1INYXOEs8eCTgsS69fPjoGU/GxXx/
	 pX91RRszEXSYuSNhriPi4sedAZH4G9nZDIKoXsxUbT09VkQ6JUQ7h39XKdu2ycriII
	 MJMPxojHWbv4Q==
Message-ID: <sashiko-outbox-281532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v7 08/15] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261221-mptcp-pm-userspace-id0-case-v7-8-afe925038cce@kernel.org>
References: <20261221-mptcp-pm-userspace-id0-case-v7-0-afe925038cce@kernel.org>
 <20261221-mptcp-pm-userspace-id0-case-v7-8-afe925038cce@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 11:17:34 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: missing ns2 subflow close wait after
  userspace_pm_rm_addr()
--

commit 84dec01103514b0818876fe9ae1f62626411038b
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This commit fixes userspace_pm_rm_addr() to poll the RmAddr counter on
the receiving peer instead of the sender, and adds wait_event() calls on
ns1 for subflow closure after removing an address.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 04011c6ae9888..ca1048705fe5b 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4162,6 +4166,7 @@ userspace_tests()
>  		userspace_pm_chk_dump_addr "${ns1}" \
>  			"id 20 flags signal 10.0.3.1" "after rm_sf 10"
>  		userspace_pm_rm_addr $ns1 20
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
>  		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0

[Severity: Low]
Can chk_mptcp_info and chk_subflows_total now race with ns2 closing
subflow 10?

Earlier in this subtest, userspace_pm_rm_sf destroys subflow 10 on ns1.
mptcp_pm_nl_subflow_destroy_doit() increments MPTCP_MIB_RMSUBFLOW
synchronously, so wait_rm_sf returns before ns2 processes the FIN/RST.

Without the 1-second timeout stall in userspace_pm_rm_addr $ns1 20,
mptcp_pm_rm_addr_or_subflow() on ns2 only closes subflow 20 before
incrementing MPTCP_MIB_RMADDR, and the new wait_event only waits on ns1.

Subflow 10 on ns2 closes asynchronously in mptcp_worker() ->
__mptcp_close_subflow(), which defers while sk_receive_queue is
non-empty during the background transfer, so the subflow checks can fail
intermittently on ns2.

Commit "selftests: mptcp: join: explicitly remove userspace pm
addresses" only partially mitigates this when userspace_pm_has_addr
succeeds, leaving older kernels and subflows already in TCP_CLOSE
unsynchronized.

Waiting for MPTCP_LIB_EVENT_SUB_CLOSED on ns2 (after userspace_pm_rm_sf
or alongside the wait_event on ns1) would synchronize both namespaces.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221-mptcp-pm-u=
serspace-id0-case-v7-0-afe925038cce@kernel.org?part=3D8
