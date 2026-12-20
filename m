Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765772;
	b=sJIUZuXe6qDkjQ6k5G8pcoI5xUoyXZbnhXyjhr114GbRg4F/KOlB4Y3xCwgZGjLd6uEs
	 +ZHG2P6tmc98TX/5Qq3ZjYTqTQl7w3XihzlKKf5+rrcuPaGJv4d/NFRCu5ReFws7w/4qJ
	 WQIDu/G/10MMz/C34xCORIPB+J2ffC8AoYPlJZ/Dm6XEz+7Lf+fktRdluk5Kttb8wBvK+
	 qXhOZt3MESxdtOr0fR0QNsbDoVf2kUTSoTCFpmgJLsRI3GUwfrV4OJXpgMqnAThXv1EiW
	 y9SzUAdWfrZJRKUqF0F65U+sggDMKwpts/OteXOcz0L/XoIDxaMitbfd07odHiSYiLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765772;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mK3s9GztvY8Rw4S+Pgl11u5qMxioExdLP9DOo83tcS0=;
	b=WFsEOa+3OXyMVM3yy0OpmLKzekVsqYkY7eq+YpdQLN5i0cuOStJrHeXkueRXrRDLwzhN
	 YhXYnlkOAqqzH3uTTgd0x6Uqr1pxBbH/TPB6ALntJd2oreu4XlzUevhWiBGYgi3cNDs6/
	 NxgBdWksiyt21MgM+ZdkCM3g8+QL4RNVw7rjfKu5T7opTAfyS48H/w8Ux5mvirPghWdU+
	 9JsLaHfGyb0uBuEOttWukDQDR0CBEq98032vScLGYQaZJP2R8J2EU6+1zTzdjmHNA+NCD
	 XMwUdn8lCoCl7Zmu13QbkZ2cky+mYica4o9zBpszYQ0ImAEtpAtF7OWXk+y/fV9rSpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNZWdhQ5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45831606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 11:22:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eNZWdhQ5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B8EFC1F000D9;
	Sun, 20 Dec 2026 11:22:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797765771;
	bh=mK3s9GztvY8Rw4S+Pgl11u5qMxioExdLP9DOo83tcS0=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=eNZWdhQ5CmE/bAe9JxJ1Gnqq/hODv8ltta3vAbbSZ5GLdtTJb8/ku6mGv7qH/71Ve
	 F4NN8x9ntYzT2/OX7YMMto43EiCnRQ27c64KK1dCb+UdSwjZAVrdN7bm4SpUWQ4sVt
	 8wmB5iAKVNhRhR8UrrN51rOLLkd9HvXFperNnowewEcOyoukjH5UZSsv2FIc7J/I1j
	 8odN+37VZAE8Dme331O0MjjqpLXdliyWSZqx2uUr0mcKyM4QVTt8EZTkZJ7ZINhHvH
	 Y2y6AZDKfKDt5gBAy2HHJj64QaUN9jVYQhRcHfizj6QcNYX/EE9iygt0mkJ0G99t+O
	 mrIMGTEsCaX/Q==
Message-ID: <sashiko-outbox-280307@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v5 2/7] mptcp: no longer fully_established
 after a fallback
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWF0dGhpZXUgQmFlcnRzIChOR0kwKQ==?= <matttbe@kernel.org>, "MPTCP
 Linux" <mptcp@lists.linux.dev>
In-Reply-To: <20261220-mptcp-reset-mpj-early-v5-2-cfe29618da22@kernel.org>
References: <20261220-mptcp-reset-mpj-early-v5-0-cfe29618da22@kernel.org>
 <20261220-mptcp-reset-mpj-early-v5-2-cfe29618da22@kernel.org>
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
Date: Sun, 20 Dec 2026 11:22:51 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] mptcp: write-write race on fully_established in
  __mptcp_try_fallback()
--

commit c2087c6d43182594135852bbc884edfe6264767d
Author: Matthieu Baerts (NGI0) <matttbe@kernel.org>

mptcp: no longer fully_established after a fallback

This patch clears msk->fully_established in __mptcp_try_fallback() so
subsequent PM and MP_JOIN paths can bail out early after a fallback.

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
Can a concurrent check_fully_established() overwrite msk->fully_established
back to true after __mptcp_try_fallback() clears it?

__mptcp_try_fallback() clears msk->fully_established under
msk->fallback_lock, whereas check_fully_established() calls
__mptcp_subflow_fully_established() under mptcp_data_lock(sk) without
re-checking fallback state.

While an active MP_JOIN subflow is still in TCP_SYN_SENT
(msk->allow_infinite_fallback is still true and __mptcp_subflow_connect()
has already set subflow->remote_key_valid), a RST|ACK with seq =3D=3D 1 and=
 a
DSS option with A=3D1 can race with fallback on the initial subflow:

CPU0 (initial subflow)            CPU1 (MP_JOIN in TCP_SYN_SENT)
                                  tcp_reset() -> mptcp_incoming_options()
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
                                      <-- permanently flips back to true

Because later __mptcp_try_fallback() calls return early once
MPTCP_FALLBACK_DONE is set, msk->fully_established remains true for the
rest of the fallen-back connection.  This defeats the early-bail behavior
added here and causes follow-up commit "mptcp: pm: kernel: skip not fully
established msk" to keep acting on the fallen-back connection.

Checking !__mptcp_check_fallback(msk) under msk->fallback_lock before
setting msk->fully_established in __mptcp_subflow_fully_established() would
avoid the overwrite.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220-mptcp-rese=
t-mpj-early-v5-0-cfe29618da22@kernel.org?part=3D2
