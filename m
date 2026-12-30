Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673355;
	b=aJn5jK1zxHQL/XL8dqVzuSwvY/ohWu94C08e0yBEjnvl++nWYtQJF4262zpw6hJvGy9/
	 lr0t9yZGjZr2DwRLJzSRNgNu8PMcOmYOu5f5jmEOZFP14JOT68JW8qDB9gBX9tWZQTcm1
	 8l7XSr76zoCnb1IKN6Cj1mtMNQ+gqCoTndCTdPa1SJ2+nzml9IOv5FrIuQXmYpWYRkFdP
	 z3rg0sZQ6GsH8BLLex8Vx8rTQ4mLVZIcd720G7M/+oywC0tOQzKGsh4fG9xJBXxy4O0Ci
	 Dbd+Xct77+M35Bp89kiNbSHr5sXmfO4CO1etvPXAO43KxyqXELSMQelR/Ap4gp6rjJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673355;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=wCXqLEzWdpJP+ztfLQ1gRIXwDXAeID/+S/DQklrpDVo=;
	b=jKh0aYFYXYCNVzJlNAKwWJsaf/BA9yylxxEONBHZztZ6UZ1SLAnULz+7VDHR8NZJpFoL
	 pYoRkF2MXhE68rf6gqEOHcC2DfJC6eH4stkl8gyErWZFK3Glyx89fyrL2hqHCpirpmRSK
	 rdONy2Y5eH+XezphAG8gBvHf9vbRdt0QkW0DwJ4BWkl4hIFX3+vQ9oyeutcYflJYPw9c9
	 23dlIGYCb7ceth70Pt7Un9WJ/JwVV9iCMBJkcEeCi1xNEt7Ssd+WkUX/8ybRnXU0rhOGy
	 NRsze+uMrv9+uyrcBOuc8GbgwF62mant5Wh6Xn4Ioe3pI0ibkmOAeZ/k1Vlopqu9b9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJqdfgn7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCE8B606A31F
	for <mptcp@lists.linux.dev>; Wed, 30 Dec 2026 23:29:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aJqdfgn7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 962DE1F000DA;
	Wed, 30 Dec 2026 23:29:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798673355;
	bh=wCXqLEzWdpJP+ztfLQ1gRIXwDXAeID/+S/DQklrpDVo=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=aJqdfgn7iZUvcQdwdTkSc3UiFGQrs7vK7NQ5dAACOLGnIwG7GLUVGjpAicJXAMb9+
	 iR4v3B3fFm6IeWJKCB0n0vsJq2ybA2Vtn/n6Li1rIXrwDOrTgJyVmFpD6Rk3xbDDiq
	 oqyvGxpSphfdq3E6UcJEHsFB9TzP67Y0XyxMfhZRr7KJ0zbICGmrT597fNIAPe/kSK
	 E+qSrHLiQMIqi8Yu/kxVk3a02JRBlOjgrcXZuQN2/xP3832KsEHKxf6rAGdwMbAORa
	 XBCMTwteLE9yshrHB5PmGxI6YiqIDRvExtU2WcOATBDbI+IcrZJZST/UcZeYuyXimw
	 ldFKXlp/v/dCg==
Message-ID: <sashiko-outbox-293410@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net 11/11] mptcp: pm: tolerate extra_subflows reset on
 disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org>
 <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-11-ab56669a26ee@kernel.org>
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
Date: Wed, 30 Dec 2026 23:29:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: disconnect-reconnect race bypasses
  __mptcp_pm_close_subflow() guard
--

commit 7c3c1a3fa7742d84f9bfbcc6ece9bcd6ce215958
Author: Tao Cui <cuitao@kylinos.cn>

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit takes the msk socket lock before accounting a subflow in
mptcp_pm_nl_subflow_create_doit(), shares __mptcp_pm_close_subflow() with
the userspace PM, and replaces the WARN_ON_ONCE() in
__mptcp_pm_close_subflow() with a rate-limited warning skipped when the
socket is in TCP_CLOSE.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index d2af8dd0b723d..40158d14f8c94 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1298,8 +1298,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct =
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

[Severity: Medium]
Can a disconnect followed by a reconnect bypass this TCP_CLOSE check and
still trigger the warning or corrupt extra_subflows?

In mptcp_finish_join(), mptcp_pm_close_subflow() runs in softirq without
holding lock_sock(parent) or mptcp_data_lock(parent).  A local application
reusing the socket via connect(AF_UNSPEC) and connect() can transition the
socket out of TCP_CLOSE before the decrement runs:

CPU0 (process)                      CPU1 (softirq)
                                    mptcp_finish_join()
                                      mptcp_pm_allow_new_subflow()
                                        extra_subflows++
mptcp_disconnect()
  mptcp_set_state(sk, TCP_CLOSE)
  mptcp_pm_data_reset()
    extra_subflows =3D 0
                                      mptcp_data_lock(parent)
                                      ret =3D false
                                      mptcp_data_unlock(parent)
mptcp_connect()
  mptcp_set_state(sk, TCP_SYN_SENT)
                                      mptcp_pm_close_subflow(msk)
                                        state !=3D TCP_CLOSE  <-- warns

When extra_subflows is still 0, inet_sk_state_load() sees TCP_SYN_SENT (or
TCP_LISTEN / TCP_ESTABLISHED) and emits a spurious pr_warn_ratelimited()
warning.

If the reconnected session has already incremented extra_subflows before
mptcp_pm_close_subflow() runs, the decrement corrupts the new connection's
counter instead, which can prematurely set accept_subflow to true for the
kernel PM and later cause an underflow warning when that subflow closes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230-net-mptcp-=
misc-fixes-7-5-rc1-v1-0-ab56669a26ee@kernel.org?part=3D11
