Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798111363;
	b=OeMwd0ZiyTiaeqZQIsXN22beGjQ3zMvVx5Xc4x1O4TfypE69+bTbfIr9x+juyTrTKIuB
	 Hvx6ZY0os9SpkFlkTO/YytBOTNYCEVfyRqLwDI0wfhvTYl6yClmwhFPGeNlhhBROmSNe3
	 QqOe/epW1Pqh5iEjWk7RVcltJ8MI1niJ+0S0l2xT9/Rv2Ox3Av/XMngVyWLSz3jsuWqv4
	 28aTCVZkkmUUGKnVsC3bNgPb3Ksr+f0Px/B2yGWQKxm+u1p5AnzVkzHhS3Xtp4QhUNGln
	 mQ1UkDI8uYxiKOBYV07XtlaLKY7BvRsC2zS+ltCc9wjE1Kg/XQlwJVlcqF0x8/ftoSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798111363;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=kc1TMqwxIRmFkWpSCjKNiEEV6ID7hkFryoih1KUMzF8=;
	b=nFim4I2zBuKZFVKozPqn0U3j8xllPYiBEh4jEGvSLSZT5S5l3Jfr5At2gwW9BgP0rmae
	 JaLyqromLjvjn8frfZalVDOhg0z0enVPlV5rUdxk+epbNTSt5b0P8BOSCj3eOfDbVF9I/
	 V7Lsr7pKqCvBDCBuIOJsBalihiRAFnzScbd7XGaa7cTGAFbGJFxj+JIeaV9Rn6oKr/xvS
	 h7Bdo9Gn1OPDwPW3lni6bCoACegcpaylfPH/udULsiJLTmepO3s5PNXVXUTtC37j9SEhk
	 LtAVxrY5VPdx5ptcbIxyTe+TFYEKMjTOqd5OvpAQ1YdvF0Gdmp78syqWysxf2Ah6fCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPntSyf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69AC5606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 11:22:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SPntSyf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0AD301F000DA;
	Thu, 24 Dec 2026 11:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798111363;
	bh=kc1TMqwxIRmFkWpSCjKNiEEV6ID7hkFryoih1KUMzF8=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=SPntSyf0VqCE9g/fxVgdGTfWnXUxKm/rJXlBK0rfo34Q3V0MtHzN1ZUa2PUkRk6qN
	 bjA0Y4QhXUN8R9kq9rjw5CrxEhsu4f0LY4BeTyy3Oa8fOhihbaQXpp/rz/Vy2Rwl4c
	 6B6rOaId07nmTeXlgt2EdgEWdUpJK8rW1MKLMv0WjfR3d5z53J7DkSXwMHXEOQTfjq
	 EiQgV2hueihymQw29cSFdUU59NsXkLm2BWyjwmM2iOYBMOahYDdru4UCVj9/V+uwPf
	 +t8fgc4d5aAjiVMt5/UnrOZAvnxYG38lIMfThjxSc/hbtB/f1wn6/0760kTGlWz9Ay
	 +hcB2yzutpfRQ==
Message-ID: <sashiko-outbox-287231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next mptcp-net v9 10/19] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261224-mptcp-pm-userspace-id0-case-v9-10-b2d3d2611e5b@kernel.org>
References: <20261224-mptcp-pm-userspace-id0-case-v9-0-b2d3d2611e5b@kernel.org>
 <20261224-mptcp-pm-userspace-id0-case-v9-10-b2d3d2611e5b@kernel.org>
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
Date: Thu, 24 Dec 2026 11:22:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] selftests: mptcp: SUB_CLOSED wait races with extra_subflows
  decrement
--

commit 851fd29aef81d31ea67c529fd4856d9a7c31a6a3
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This patch updates userspace_pm_rm_addr() to wait for the RmAddr counter
on the peer namespace instead of the sender, and adds explicit wait_event
calls for MPTCP_LIB_EVENT_SUB_CLOSED in userspace_tests() before checking
subflow counters.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/test=
ing/selftests/net/mptcp/mptcp_join.sh
> index 04011c6ae9888..605991b908f6d 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4189,6 +4195,7 @@ userspace_tests()
>  			"subflow"
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1
>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
>  			"after rm_sf 20"

[Severity: Low]
Can waiting on MPTCP_LIB_EVENT_SUB_CLOSED still race with the decrement of
msk->pm.extra_subflows before chk_mptcp_info and chk_subflows_total run?

In mptcp_close_ssk(), MPTCP_EVENT_SUB_CLOSED is emitted before
mptcp_pm_subflow_check_next() decrements msk->pm.extra_subflows.
Meanwhile, mptcp_diag_fill_info() reads msk->pm.extra_subflows before
taking lock_sock_fast(sk) and reuses that value for mptcpi_subflows_total:

CPU0 (ns1 kworker)                 CPU1 (test / ss)
mptcp_close_ssk()
  /* holds lock_sock(sk) */
  mptcp_event(SUB_CLOSED, ...)
                                   wait_event returns
                                   mptcp_diag_fill_info()
                                     READ_ONCE(msk->pm.extra_subflows)
                                       <-- reads stale 1 before lock
                                     lock_sock_fast(sk) /* waits */
  mptcp_pm_subflow_check_next()
    /* decrements extra_subflows */
  release_sock(sk)
                                     mptcpi_subflows_total =3D ...

If CPU0 is preempted between those two calls, ss on ns1 can read
subflows=3D1 and subflows_total=3D2 and spuriously fail chk_mptcp_info and
chk_subflows_total. The same race applies to the earlier subtest when
userspace_pm_chk_dump_addr is skipped.

Reading msk->pm.extra_subflows inside lock_sock_fast(sk) in
mptcp_diag_fill_info(), or updating extra_subflows before emitting
MPTCP_EVENT_SUB_CLOSED in mptcp_close_ssk(), would close this race.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261224-mptcp-pm-u=
serspace-id0-case-v9-0-b2d3d2611e5b@kernel.org?part=3D10
