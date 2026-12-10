Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873597;
	b=jHRT2I3j3MajWxTZmu2l8LtYu7WyP8pzuTeObPUrpXxXxZL9FT8jW2Xdp+IEtojzSGfV
	 wVqft18cgtmULS0RqS8qVOiMygQRul35Skj1mv3u4HxZp3L5/k91kkaOqjwsVpqCbdUyT
	 XhaP9YbXCz0Wnapd/aGoM2tHMaqfxoB8HR7YYRSnmpVJBm3B2Qo5oZon6mY/k4lcj22fv
	 +pTo88SAyofUWAqCAV6jBuY9OrpbYLzGJml/MjmyRrKzOXsnPWc/BofXfZ9sWarW6+0Fe
	 9hbyHmfBwveqVAnSJ5R7QYCvLwLwx2l6X4OlEmiWoKNE2sks0+TMKuy4glD6+sadSfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873597;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IURgQgXygTAr6l+DgMIOCgH4LV3I2JVt4IFiRLZjQdE=;
	b=A3x54pzas5WdTaav+8XA1f+NJvxQLv61Naod5XsuWHbGeiXOAw1om7o2CixZVqevJFYM
	 EO6JsUWKEq9ch1l7thgrw5LinYezmD7KIfQSTCmZ42+sbyJ2G69/FHPmkFZBi1l4nKaGV
	 iDvbcyoVQjYyfKlXbc0v0TnMBsFkEc/KPY+1jdkor/t1Mv/ENoYvigpUR7di4D2+yYhgm
	 dGSIiaqAQa++ICZlXT1kd2eOePmnCrrb06n0SgjcfPLYG6w3pNvIHOrUOSOxbYMYyGaTx
	 Rj0QxHnkOOCaYwsr9F2Ea1myitQQJVhDIpYyia+R9mR/84xZWPGxhdQk2kPrmWMz5Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMvtxFfk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98BD2606A31A
	for <mptcp@lists.linux.dev>; Thu, 10 Dec 2026 03:33:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VMvtxFfk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F00E1F00936;
	Thu, 10 Dec 2026 03:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796873597;
	bh=IURgQgXygTAr6l+DgMIOCgH4LV3I2JVt4IFiRLZjQdE=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=VMvtxFfkiUSnMOi57wxxqwtwMa8amhEM/IkKODUN2LPArMBzQ/Eh5YaWplYfC/UWM
	 Ey9ewLHtnzUfrFNXCJpxAvbn05ipE9pPkK4n1HacKTWGpaBSeaTxtmCByMqfUQNIvy
	 4O0tGJZGGdG7uSwo/8ds9LFjGMUCmfT42MNpMaQlX4XlZofXq4JOQ9JGVQPiyp5Ddb
	 +2kD9q/CI+qwk9XuTD6FYUU8C9VCd7RXBJTZq8YHC5fj8AH5zR8gtqofWfxF4RytJE
	 w5uFHJa3WGYC6LB9bHW9vVMdJEsIiICaevOXDR3q8YyrG3fjPE2yf2HhaKePUr3KNA
	 j5jUgRUgX3Cdg==
Message-ID: <sashiko-outbox-260082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH mptcp-next v15 04/14] skbuff: avoid RMW on the zerocopy
 flag in msg_zerocopy_complete()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <cd0650ac4fbc2f52363c480c497ca0f46da0fa4c.1796872674.git.tanggeliang@kylinos.cn>
References: <cover.1796872674.git.tanggeliang@kylinos.cn>
 <cd0650ac4fbc2f52363c480c497ca0f46da0fa4c.1796872674.git.tanggeliang@kylinos.cn>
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
Date: Thu, 10 Dec 2026 03:33:14 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] skbuff: zerocopy bitfield in msg_zerocopy_complete() still RMWs
  and races
- [Low] skbuff: commit message misstates socket lock serialization for
  TCP/UDP/vsock
--

commit 2f3455b6dc5200dcf5fce277cfec049ba3fd4e0c
Author: Geliang Tang <geliang@kernel.org>

skbuff: avoid RMW on the zerocopy flag in msg_zerocopy_complete()

This commit changes msg_zerocopy_complete() to clear uarg_zc->zerocopy
only when !success instead of performing a read-modify-write on every
completion.

> Only write the flag when !success. All writes after the ubuf is
> published then store 0 and can not overwrite each other. No functional
> change for TCP, UDP and vsock, where the socket lock already serializes
> the flag updates.

[Severity: Low]
Does the socket lock really serialize zerocopy flag updates for TCP, UDP,
and vsock?

msg_zerocopy_complete() runs without the socket lock via skb_zcopy_clear()
from skb_release_data() on TX completion (success =3D true) as well as from
skb_copy_ubufs() and __pskb_pull_tail() (success =3D false).

TCP, UDP, and vsock all share a single ubuf_info_msgzc across multiple
skbs (for example via msg_zerocopy_realloc() or GSO segmentation), so an
unlocked success completion in softirq could already race with a
concurrent zerocopy =3D 0 clear and overwrite it back to 1.

> diff --git a/net/core/skbuff.c b/net/core/skbuff.c
> index c1f98b1421a3f..cbadd34c05501 100644
> --- a/net/core/skbuff.c
> +++ b/net/core/skbuff.c
> @@ -1906,7 +1906,8 @@ static void msg_zerocopy_complete(struct sk_buff *s=
kb, struct ubuf_info *uarg,
>  {
>  	struct ubuf_info_msgzc *uarg_zc =3D uarg_to_msgzc(uarg);
> =20
> -	uarg_zc->zerocopy =3D uarg_zc->zerocopy & success;
> +	if (!success)
> +		uarg_zc->zerocopy =3D 0;
> =20
>  	if (refcount_dec_and_test(&uarg->refcnt))
>  		__msg_zerocopy_callback(uarg_zc);

[Severity: Low]
Does clearing uarg_zc->zerocopy still compile to a non-atomic RMW because
it is a bitfield?

include/linux/skbuff.h:struct ubuf_info_msgzc {
    ...
		struct {
			u32 id;
			u16 len;
			u16 zerocopy:1;
			u32 bytelen;
		};
    ...
}

Storing 0 to a 1-bit bitfield still emits a compound read-modify-write and
cannot use WRITE_ONCE().  When tcp_sendmsg_locked() clears zerocopy while
skb_copy_ubufs() -> skb_zcopy_clear(skb, false) runs in softirq, KCSAN
reports a data race even under CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC.

It also risks silent corruption if another bitfield is ever added to the
remaining 15 bits.  Changing zerocopy to a plain u8 or bool adds no bytes
to ubuf_info_msgzc, avoids the bitfield RMW, and allows
WRITE_ONCE(uarg_zc->zerocopy, 0) as in io_tx_ubuf_complete().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796872674.gi=
t.tanggeliang@kylinos.cn?part=3D4
