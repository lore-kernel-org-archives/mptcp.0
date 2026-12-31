Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696992;
	b=NLHYTQi3ohGWhHOQIjFYRVwRgrNcphoAKEKbTpMy3rEQt+LLuqAN9B4Jhf9guTz5ttgA
	 /XlZM/1nTTDTX4YXtV9DH+JEIAtbuSNxXQRqT/X27M4K2AYocJu3XfVHGxszTdGcFvE76
	 Z1Ri7BuDJhR7K+sks2+t0qYkNQeUJzVtSadWoFbghQoz6FSjsEnSRtdvdRM+JrKQ6ILqH
	 WyXEh4eZbiPDefCvO4nYJjmrskpQAjbmU4fhGv0hFRFQkjb+0XyCO6mPsTHNkcAxn5cnG
	 hriTseXokh/ccVdMnf5XS1Cp/eccZ9ucx8Y2EpMnzmqoKtPG7hZSwG7RaDXugJ2pItw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696992;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=etiUW13ZJawqliDuxtScmPQaTtods2ejz+EFO9xBG14=;
	b=4AdMkQZJTQZ30FWd4mE3LLTmFWN+FhbssqtynqlDs04Vg7j96KNeNWsyJbxoE96jdIrd
	 nedF79W1YWh1pu5aAaBZX9DdkLrpikED1/JKojd2wusrY0KUsW6OemMSb1wc1mkElSKta
	 cU2I3wvr5rPbdnZKzoW7NNZZMBselm72Od1Gn3+3HbZU1WRtNkWvepLjmvrUJWppUE/JU
	 IEkB66187tK+lp0s6RFlfOKArdFkwam+RtKoFx6QCqXftF0pSR/T+u1Aq4zb8DE7UN9Qm
	 JFfSvUvBio75ltptcdVARE7O7Af41MwhUDSqCH+3CqLleUzrA0k0uim91o86i6T36Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXAIdT9d;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F89F606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CXAIdT9d
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DDDF41F008B3;
	Thu, 31 Dec 2026 06:03:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696992;
	bh=etiUW13ZJawqliDuxtScmPQaTtods2ejz+EFO9xBG14=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=CXAIdT9d530SeHHjB3drk+qSK4nlYBDFX1l5Rm0fXuYrDYuRqxYt1Smci9FYcCLDT
	 77ZMfSvOsKP0AdxCRNFq70Am/IwFH691QxEEmjhqSIx2ThzW20abu2veQe7SO3XWGY
	 fDreTbjZrSGXM/fx+/7H3LTvqqvRcEMEQgXDqRNGqUDn1OWI862ETkmNbjX6FmjNs9
	 LyRZQfLHkKHDBeU5lWzTGCtQpAsvNj9z+qtcxOy/Msgioi9LCbtrVZz/Oy+NlLfVAV
	 Up25S6BrYg5LpttlpyqlzaT3/O8X8ypXDMACRFQ2AEl10u3zWpyW5fyY2BhQh5DatM
	 ZjThKC0aQEobQ==
Subject: Re: [PATCH mptcp-next mptcp-net v10 10/19] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:11 +0000
Message-ID: <179869699146.3131.15200267384526534161@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-10-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-10-446ff86ebfbd@kernel.org>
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

- [Low] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh), the subtest…

--

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This commit makes userspace_pm_rm_addr() check the RmAddr counter on the
receiver side instead of the sender side, so that it no longer waits for the
whole timeout. It also adds explicit waits for the SUB_CLOSED event in the
userspace PM subtests that remove an address or destroy a subflow, before
their counters are checked.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 04011c6ae9888..605991b908f6d 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4159,9 +4163,11 @@ userspace_tests()

[ ... ]

>  		userspace_pm_rm_addr $ns1 20
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2
>  		userspace_pm_chk_dump_addr "${ns1}" "" "after rm_addr 20"
>  		chk_rm_nr 1 1 invert
>  		chk_mptcp_info subflows 0 subflows 0
> @@ -4189,6 +4195,7 @@ userspace_tests()
>  			"subflow"
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1

[Severity: Low]
Is this wait enough to guarantee that the ns1 subflow counter has been
updated before it is checked in the "userspace pm create destroy subflow"
subtest of userspace_tests()?

The event is sent before the counter is decremented:

net/mptcp/protocol.c:mptcp_close_ssk() {
    ...
	if (sk->sk_state == TCP_ESTABLISHED)
		mptcp_event(MPTCP_EVENT_SUB_CLOSED, msk, ssk, GFP_KERNEL);
    ...
	mptcp_pm_subflow_check_next(msk, subflow);
    ...
}

pm.extra_subflows is only decremented in mptcp_pm_subflow_check_next().

The worker holds the msk lock at that point, but mptcp_diag_fill_info()
samples the counter before taking this lock, and does not read it again:

net/mptcp/sockopt.c:mptcp_diag_fill_info() {
    ...
	info->mptcpi_extra_subflows = READ_ONCE(msk->pm.extra_subflows);
    ...
	slow = lock_sock_fast(sk);
    ...
}

If the ns1 worker is preempted between the event and the decrement, until ss
has sampled the counter, could this one-shot check later in the subtest
report 1:0 instead of 0:0 and fail?

		chk_mptcp_info subflows 0 subflows 0

The address dump between the wait and this check is done on ns2, so it does
not synchronise with the ns1 worker.

The note below the --- line describes this race as only theoretical. The
window is indeed narrow, and the result would be a false failure of this
check, not a kernel problem.

The similar wait in the "userspace pm add & remove address" subtest, before
the "after rm_addr 20" dump, looks less exposed. The ns1 dump takes the same
msk lock in mptcp_userspace_pm_dump_addr() and waits for the worker, so only
kernels without this dump support would be affected.

Would it make sense to poll the subflows value until it reaches the expected
number, with a timeout, to close the window in both places?

>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
>  			"after rm_sf 20"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
