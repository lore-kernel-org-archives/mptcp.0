Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944770;
	b=TtpmEIWi8To9DzylMxU+s9xgKycS9Izi0fgta7We4FH6xvi0It73yPR647W+nZizM9hp
	 9oYTSXJjKWsdEsk6QfrvN6Di7KKp3va9hlPnJHozVrdiwvrlvVnCP2S30yko0QJ95LPoi
	 Xa50289h3NekmY9FIRYuZqWdZDxHWmXbpwYc01oi7hf3JrWY1PuTrI+rfG8fKKZn/RrMe
	 FioFta7UxR1TzMKMHvONVXpdnZ4evnueVvlMIXGGwx9In/HfUcbQfTNEhdFOOqGgSg3vX
	 olS0Q40CcEkZCnp8/3jPpfnUfh5MX5wrn9Xm/7ghc4hAZHTYcIIoQ1OH8LVXxUz+1zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944770;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=hW74kab1/TzI5qSkkEk01n8+zSRog/lIe3qejmJ5r9g=;
	b=pUF+1YilUtxptTsRET4lLmtM31w3K7gWYvvF5hlYFQZMsnkW7MsarNx6u5TAnGN4iN6z
	 RR2CA/PxLbH2stR7XydYReOHiggixz2RV+4agDY9VhTMIzblT0EveNP1vdRXlibcTmV6Y
	 uSTUfVQz06op4RU4DlGknQ3NZ0TxzK1ufeLoLcHxA8EU3B+hy+J0zUUvXz0UQSkjCELWw
	 iX6fYTE5kTloox+JHRJFSZp86lB8H2dqH8BR9NPEWs7dxeyGl13/gMy6zMEVPzx13pXEU
	 A+lsHkrhO4PRQpSsDWrp2kVFrwghJL73Q398vVvYIWf/+tz1CnKaOTpBOzFHhyjpg6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk9RX6zB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5694B606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 13:06:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Tk9RX6zB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F47F1F000D9;
	Tue, 22 Dec 2026 13:06:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797944770;
	bh=hW74kab1/TzI5qSkkEk01n8+zSRog/lIe3qejmJ5r9g=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Tk9RX6zBpFZjSAWmSfzeknnyt3QN3neYy5ylHp0WKH874BYACuwUrjH+v6EE2ND1q
	 TI9pyGctOTRsoAhQrpuMKOMsJTBViQdbho4ba4rENfb1/j/edaCMudw1HwglZXqVIm
	 H5YxA8OoYn2sesToyHt7PjSfwAlGfyj/EvTft9XVOkE3lUUnsYcmDN2Rg48Ep7qk4D
	 V1dVKwlWkiYNmBnJ5KBnVXQ5j21Zp02o+z/UUV3cekjFXndgLTjJ59AlVx4ue+KzdH
	 LgMC7I7IVEU6tgB8CJjoMvjcBdEwyE8kX3f/WOMIt4EaC2+XUx74NYRlr84lPClFhw
	 lkg5G4+Pnfi6Q==
Message-ID: <sashiko-outbox-284347@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-net 12/13] mptcp: pm: tolerate extra_subflows
 reset on disconnect
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-12-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b@kernel.org>
 <20261222-mptcp-cmason-fixes-extract1-v1-12-1869f51c504b@kernel.org>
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
Date: Tue, 22 Dec 2026 13:06:09 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] mptcp: disconnect-reconnect race still corrupts
  extra_subflows accounting
--

commit 6a35d9aa0aab4bd2fd5b056fb948479597ededed
Author: Tao Cui <cuitao@kylinos.cn>

mptcp: pm: tolerate extra_subflows reset on disconnect

This commit replaces the WARN_ON_ONCE() guards on extra_subflows
underflow with a clamp and a rate-limited pr_warn(), suppressing the
warning in __mptcp_pm_close_subflow() when the MPTCP socket is already
in TCP_CLOSE.

Link: https://github.com/multipath-tcp/mptcp_net-next/issues/629

[ ... ]

> diff --git a/net/mptcp/protocol.h b/net/mptcp/protocol.h
> index 0c41ebb0e402a..0efc19b52da4b 100644
> --- a/net/mptcp/protocol.h
> +++ b/net/mptcp/protocol.h
> @@ -1292,8 +1292,14 @@ u8 mptcp_pm_get_limit_extra_subflows(const struct =
mptcp_sock *msk);
>  /* called under PM lock */
>  static inline void __mptcp_pm_close_subflow(struct mptcp_sock *msk)
>  {
> -	if (!WARN_ON_ONCE(msk->pm.extra_subflows =3D=3D 0) &&
> -	    --msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
> +	if (unlikely(msk->pm.extra_subflows =3D=3D 0)) {
> +		/* the counters might have been reset by a disconnect */
> +		if (inet_sk_state_load((struct sock *)msk) !=3D TCP_CLOSE)
> +			pr_warn_ratelimited("extra_subflows underflow, msk=3D%p\n",
> +					    msk);
> +		return;
> +	}
> +	if (--msk->pm.extra_subflows < mptcp_pm_get_limit_extra_subflows(msk))
>  		WRITE_ONCE(msk->pm.accept_subflow, true);
>  }

[Severity: Medium]
Does extra_subflows actually stay correct if the socket is reconnected
after a disconnect, as the commit message claims?

Because __mptcp_pm_close_subflow() only guards against extra_subflows
being 0, a stale failure path from before the disconnect can decrement
the new connection's active counter instead:

CPU0                                 CPU1
mptcp_finish_join()
  mptcp_pm_allow_new_subflow()
    extra_subflows++ (0 -> 1)
                                     mptcp_disconnect()
                                       mptcp_pm_data_reset()
                                         extra_subflows =3D 0
  mptcp_data_lock(parent)
  __mptcp_finish_join() -> false
  mptcp_data_unlock(parent)
                                     reconnect + new subflow
                                       extra_subflows++ (0 -> 1)
                                       accept_subflow =3D false
  mptcp_pm_close_subflow()
    __mptcp_pm_close_subflow()
      extra_subflows-- (1 -> 0)      <-- decrements new connection's count
      accept_subflow =3D true

This leaves extra_subflows off by one on the new connection, re-enables
accept_subflow so remote peers can exceed limit_extra_subflows, and later
triggers an underflow warning in TCP_ESTABLISHED when that subflow closes.

The same disconnect-reconnect race affects mptcp_pm_nl_subflow_create_doit(=
),
which increments extra_subflows before taking lock_sock(sk), and in either
path a stale subflow that succeeds after reconnect is attached without its
wiped increment.  Moving the userspace PM accounting inside lock_sock(sk)
and tying pre-lock rollback to the connection generation or token would
prevent cross-connection corruption.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222-mptcp-cmas=
on-fixes-extract1-v1-0-1869f51c504b@kernel.org?part=3D12
