Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798487315;
	b=hhr/yjgzOjFQXPJ65+qaeuCHGSToe/rmKVQH+t9JnOxhztkrL8bxe9OlQmvyWVj12CrN
	 ESdPvYnFIM/cRK1R/3b6fmX3064U188dinCljQhM9Am72ESS+nyrLsx290wNVNaeAQ8/3
	 tN0Rmri4FocVp5Zbxi92sVB0qt4K6l+OmYtVRCKxubRfgHirQzlHeVbGnOMhcEt4wZGpf
	 CaIvu3SrKwy2KjVotwelbaYcwTLR3ahGrIFmcG6MtWFswUF44aH/nDAZXrnCYVqXLyVcO
	 n3D6obMsTz520OuFe4UDjhzJ6WhTFiaZZljd6cc3NMp3/5gQay511Gjg8n8S+LsYrUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798487315;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EJJlieLTrI+NUrxtVcOAn62zObzSmpids/SV7fLExWk=;
	b=hztM5CAHI+0vUz0/1Lj2K5P+NUbVGmgHS89IcX8QlM1yf1BwXH+DtsiHYS36qHklG8gy
	 D9Zmo4P8Xld/Gp6gmZ9wAwTHlIo/0ZEaHFsv6NPJ/ezvFmuZunO+ScZcMlIBNDFANQ3lu
	 tBCatjO+fGYmpJwXxiD3dP9/LnNyrMM0IyJtQJBgunpfIBrmpoAiTmoH2w4woJpRir5Fq
	 lR2X6KQm28I38ma9LC9xnDR4ukAFNArrO3bxv9hLsLgeWiBZgbQedU2MVSEq1j2o0bZJd
	 zr0ouXhaiqecwVU31EVJ6CJwYGLGDGL71lRmJjbPAyTl0Bxx1O6BTXviMTlUkXDeZQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="VC+pg7/n";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B75BA606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:48:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VC+pg7/n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8218F1F000DA;
	Mon, 28 Dec 2026 19:48:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798487315;
	bh=EJJlieLTrI+NUrxtVcOAn62zObzSmpids/SV7fLExWk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VC+pg7/ne81ztnBMRsHgldZnJcAflLgHoXFGYIIicldljuY/3xN669yqPgXpDjyia
	 T98PveeFMKhzE39TTFLOMW9RqqPprE4J8fwipM2NzWb6WKb5Aq25/FoMz/LNb1ApMz
	 FGPagQWehUOiJLLkOZwzP6PRdTBB80Ptv+t9Ie9qP2ZQjlTk6swNIIoguDFLnQckjI
	 IGyilZjkqBWswESntzp1dwbLe/VdbwwaG+nPC5fl1LWNhcA8JmGICGcxGeuxMOMVGE
	 mTGlNVwnhuN/Z9OkwHNiK6/9ZnpfBiesRPXYbejn64y+14HhKQi/zsYsFRqt22Unux
	 HbwgfCuBSdZTw==
Message-ID: <sashiko-outbox-290801@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net v4 15/19] mptcp: pm: tolerate extra_subflows
 reset on disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261228-mptcp-cmason-fixes-extract1-v4-15-de3bfa0879d9@kernel.org>
References: <20261228-mptcp-cmason-fixes-extract1-v4-0-de3bfa0879d9@kernel.org>
 <20261228-mptcp-cmason-fixes-extract1-v4-15-de3bfa0879d9@kernel.org>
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
Date: Mon, 28 Dec 2026 19:48:35 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: __mptcp_pm_close_subflow() TCP_CLOSE guard bypassed on
  reconnect/listen
--

commit 3b6ade530d0d030e972918116a62afe44d3c2e39
Author: Tao Cui <cuitao@kylinos.cn>

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on extra_subflows underflow
with a rate-limited warning skipped in TCP_CLOSE, reuses
mptcp_pm_close_subflow() for the userspace PM, and takes the msk socket lock
before accounting subflows created via Netlink.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 289a9235533f4..9b0abbc6ad4ce 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1295,8 +1295,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct =
mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows =3D=3D 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
> +	if (unlikely(msk->pm.extra_subflows =3D=3D 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) !=3D TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=3D%p\n",
> +					    msk);
> +		return;
> +	}
> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk) &&
>  	    mptcp_pm_is_kernel(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

[Severity: Low]
Can the TCP_CLOSE check still be bypassed if the socket is reconnected
before the racing mptcp_finish_join() unwinds?

mptcp_finish_join() increments extra_subflows before taking
mptcp_data_lock(parent) and without lock_sock(parent).  If userspace
disconnects and calls connect() or listen() before the refused join
unwinds, sk_state is already out of TCP_CLOSE:

CPU0 (softirq)                 CPU1 (userspace)
mptcp_finish_join()
  mptcp_pm_allow_new_subflow()
    extra_subflows++
                               mptcp_disconnect()
                                 lock_sock(sk)
                                 mptcp_set_state(sk, TCP_CLOSE)
                                 mptcp_pm_data_reset()
                                 release_sock(sk)
                               mptcp_connect()
                                 mptcp_set_state(sk, TCP_SYN_SENT)
  mptcp_data_lock(parent)
  /* join refused */
  mptcp_data_unlock(parent)
  mptcp_pm_close_subflow(msk)
    extra_subflows =3D=3D 0 &&
    sk_state !=3D TCP_CLOSE      <-- spurious pr_warn_ratelimited()

If the reconnected session has already accounted an extra subflow by the
time mptcp_pm_close_subflow() runs, it decrements the new connection's
extra_subflows counter by one.  With the kernel PM this can prematurely
set accept_subflow to true past limit_extra_subflows.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228-mptcp-cmas=
on-fixes-extract1-v4-0-de3bfa0879d9@kernel.org?part=3D15
