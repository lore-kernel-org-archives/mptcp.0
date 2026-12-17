Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506666;
	b=cEmH+DcTMoBkKrbqCBUmukhj8xB3O0sDBZA0IfmgQKPQkTmJIRuYQos3/KsQmxDAOym9
	 Gdb0vRzP1wl44u/7x/SgCrTR3lg6PktOvuAPZScSzNghBDqzhkcilJsdLPihBo7o9I/XA
	 1SJt7pPTym1ve6gleetQTF5m7hmVcFkz2YtZLiq7JugQu3IKy1bHN0fBjJsFfOaj282MV
	 N42AdAxY49Nyxsi7Ww6MjfBBGMMiXus0cm1cOf6zQfTO/1sFhrKUt3t7FcNHwdlXwE9Te
	 QJtQerYHwMkj7KHWKWWIynEWUFzAg8tQgCzBoTCf7zOBS+RVmY5YpEGCaZuRvmlwbMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506666;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=Jqv9c4ihF8Dm3Vk1cIcSLAg4f7ewePT4/E/MYisICOk=;
	b=L/yGSzmOScmimmZT3ipPg4JyIIa34f3euDt4eMotgU5OXaazii1TU76U3B/JdDAyyb6z
	 hwNlAlGs91e49L6QZKvF3ysGX6Fq4gHbxZdtMaAiML4ajck/EKgo4of4kSfgmFkyqZl6L
	 RbGGCa8GmE+HrmJCAtKe01G73MCrzfU/9r9AnnAVR3E5rhR8tY/esZFTw186uNRspcT40
	 U11JWuFtHeoQ5uqklQ74NLUpQ+1uMUarmhif4GuyGIguX06NCl3BzREZdFOWHRyt5IO89
	 iFXOwDGmiWWxmD+HnWnnxKVVLoQP64NgKZHqLGA9euHkIlM+gXopPqH35ZpaSWIwShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWyeO7bm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2EB9606A32D
	for <mptcp@lists.linux.dev>; Thu, 17 Dec 2026 11:24:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oWyeO7bm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9757A1F00936;
	Thu, 17 Dec 2026 11:24:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797506666;
	bh=Jqv9c4ihF8Dm3Vk1cIcSLAg4f7ewePT4/E/MYisICOk=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=oWyeO7bmG6ARKgN7wMdlFeG0l5zGWXIC8SPSuLNPYcRzE3dE9KaBj1SMJHZHg2RxS
	 xi4yUs3Uck5Dt3Ni12yzQKP8xeI4xfCwtAvwqWLF6Gdp0thH5Lg84gc0uQHR6FDDVa
	 yfdWkQBQsWU4Qz0ZgAz5JRfj6W9i+3QPG0wjDmtSxWVG7RLuV/POh0VTiYCSD35+Lj
	 j0MM9X7adymrVVaG6F3dZm5zN14/LPiK/EkFbI/5EOeMH2x2ioDFwtDM0x9n3ZwsdB
	 J/v6NDvlarj+YpCIAXWZReV6eRQLL+HXP8L63d9StaRbZq2lCg6tre2tTR5ZtAKgWi
	 0yRQLpjKa+K2A==
Message-ID: <sashiko-outbox-275131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v4 1/6] mptcp: no longer fully_established
 after a fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261217-mptcp-reset-mpj-early-v4-1-a171e6dc2bfc@kernel.org>
References: <20261217-mptcp-reset-mpj-early-v4-0-a171e6dc2bfc@kernel.org>
 <20261217-mptcp-reset-mpj-early-v4-1-a171e6dc2bfc@kernel.org>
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
Date: Thu, 17 Dec 2026 11:24:26 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: write-write race on fully_established in
  __mptcp_try_fallback()
--

commit da9762f46e2ccabe709fffc55c9b843fdc2824fb
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: no longer fully_established after a fallback

This patch clears msk->fully_established when __mptcp_try_fallback() falls
back to TCP, and updates comments at mptcp_is_fully_established() call site=
s.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 14fca55d46199..963e4b842cd69 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -94,6 +94,7 @@ bool __mptcp_try_fallback(struct mptcp_sock *msk, int f=
b_mib)
>  		return false;
>  	}
> =20
> +	WRITE_ONCE(msk->fully_established, false);
>  	msk->allow_subflows =3D false;
>  	set_bit(MPTCP_FALLBACK_DONE, &msk->flags);
>  	clear_bit(MPTCP_RTX_ENABLED, &msk->flags);

[Severity: Low]
Can this clear of msk->fully_established race with
__mptcp_subflow_fully_established() and be permanently reverted to true?

__mptcp_try_fallback() clears msk->fully_established under msk->fallback_lo=
ck,
whereas check_fully_established() calls __mptcp_subflow_fully_established()
under mptcp_data_lock(sk) without taking msk->fallback_lock or re-checking
__mptcp_check_fallback(msk).

While an active MP_JOIN subflow ssk2 is in TCP_SYN_SENT,
msk->allow_infinite_fallback is still true and remote_key_valid is already
set with ssn_offset =3D=3D 0.  A RST|ACK on ssk2 with seq =3D=3D 1 and a DS=
S option
with A=3D1 can race with fallback on the initial subflow ssk1:

CPU0 (ssk1)                     CPU1 (ssk2, TCP_SYN_SENT)
                                tcp_rcv_synsent_state_process()
                                  tcp_reset()
                                    mptcp_incoming_options()
                                      __mptcp_check_fallback() =3D=3D false
                                      check_fully_established()
__mptcp_try_fallback()
  lock(&msk->fallback_lock)
  msk->fully_established =3D false
  set_bit(MPTCP_FALLBACK_DONE)
  unlock(&msk->fallback_lock)
                                      mptcp_data_lock(sk)
                                      __mptcp_subflow_fully_established()
                                        msk->fully_established =3D true
                                          <-- overwrites false
                                      mptcp_data_unlock(sk)

Because the two writers hold disjoint locks, msk->fully_established stays
true for the rest of the fallen-back connection, defeating the early-bail
checks in mptcp_finish_join(), __mptcp_subflow_connect(), and later PM
helpers that rely on mptcp_is_fully_established().

Should __mptcp_subflow_fully_established() take msk->fallback_lock and skip
setting msk->fully_established when __mptcp_check_fallback(msk) is true?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217-mptcp-rese=
t-mpj-early-v4-0-a171e6dc2bfc@kernel.org?part=3D1
