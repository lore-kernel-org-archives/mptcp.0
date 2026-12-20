Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797726871;
	b=pwf3hP4ohM0Z1oYw3ilAhbiZ6Ycu6BND4ruF2BvBbEODwdpik+OQdveohSwjkQhVB7A/
	 VGlDjylEmhG9pMi2fjjAAWieP/SMbpkf2GOuai4e1W5s+gbjhLQWzSt6+lS6rqKVF9B23
	 LEeVx9iZ6s/+L1nQN0unSXzUa+X0dQIDM+BRYeHbIchT7KI+5v6DALIUErxhau6B/N/Nz
	 hVl2aGQCUY5xn5mZK7AJweg3mhSDFZfYsK5KnkoL4wmXUw6ePfeXKnzY8wIX1PE0ewa2+
	 qFkR+U/CZj9bG3d1mv8VIlvMZ2oXA99LO68BaIbGMqhhD3Xj8bq4hkkUMcm2XL1h/Rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797726871;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b1CYEmdQEiXb253aqZIRdmuy08LxWKQT8uN9GAY2JPM=;
	b=Hilcud/dsp/ZZXmhu4++UX2vsO1FB3XOJTRioLHBDU+rOXd2meiw8PQ1W7XxkOlUV9OS
	 //BVOeSUpG1s2uMVWO6r7ulCikqdCqFRA1YAXl4IaGcnf16GCcdAEisrd5GN3waxoyJn6
	 nZWnK0Do28EZDjTJ22F5ivqejPI7Q/m93Vpiu5oxWfwkd1ucCVOps9qZXw2nVnPCBAOZP
	 WU3N/dB15wkVwuJ0uVdfTjxYI2CIUPWkg6kPn7ONeuvLMho0knmPp9q9p3J01SE3QMIwZ
	 jYaJ8TtTWiOYJwAUA0xySvr09Fg5DQolU1lrY06/RV0jU+L/LgRKgMCdDgJEAW97kPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVS8OUTQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB394606A32F
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 00:34:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVS8OUTQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 324DD1F000D9;
	Sun, 20 Dec 2026 00:34:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797726871;
	bh=b1CYEmdQEiXb253aqZIRdmuy08LxWKQT8uN9GAY2JPM=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=jVS8OUTQpBMZXU4z5UBHDR9QITK1urAe6EF7RXnrjNXyDnv7iVqxdUwYvCJyn5Bwq
	 VMx2DowDV+VRshqJiGZJnpQOV4Ytm0ahh04umvcgGjgq1Mb+fTgVUc0p3K9dD+Xt1A
	 oQhEOF2W90W8rGzPzUmsfU+P9f+nn/O7qH4BOgMomZJgOXGuNVd1komwWc1tTCSw7a
	 2i6XNKtpfcSR0GlfKMiBHy9XHkb2IFnptfIeRUUAIwX1UlZ0KshjBF9nkRlPIhTNre
	 A+7OkLHJ1XO2TERAAThDI6EHDJ2hhXXEkD6E/dfdP4TElBgjmku9QkM1sY1upyTVvQ
	 a7bSUii7YKsyQ==
Message-ID: <sashiko-outbox-279963@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v17 3/6] mptcp: add MSG_ZEROCOPY support
Reply-To: sashiko-reviews@lists.linux.dev
To: "Geliang Tang" <geliang@kernel.org>, mptcp@lists.linux.dev
In-Reply-To: <ad3a46f332986e48a0842c3f1036c620a98202cc.1797725557.git.geliang@kernel.org>
References: <cover.1797725557.git.geliang@kernel.org>
 <ad3a46f332986e48a0842c3f1036c620a98202cc.1797725557.git.geliang@kernel.org>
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
Date: Sun, 20 Dec 2026 00:34:30 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] mptcp: race corrupting sk_zckey across blocking waits in
  mptcp_sendmsg()
- [Medium] mptcp: reusing transmitted rtx_queue tail ubuf delays
  zerocopy notifications
- [Low] mptcp: double memcg charge and ignored sk_allocation in
  mptcp_zcopy_sendmsg()
--

commit ccf9f1dbff75298f9b2cbedc9521af1d9c22f594
Author: Geliang Tang <geliang@kernel.org>

mptcp: add MSG_ZEROCOPY support

This commit adds MSG_ZEROCOPY send support for MPTCP sockets by pinning
user pages into a new struct mptcp_zcopy_frag on msk->rtx_queue, sharing
ubuf_info references across subflow skbs, and updating the MSG_ZEROCOPY
documentation.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index 99ac6a61284e6..0fab8e1cd5b2c 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c

[ ... ]

> @@ -2113,28 +2257,152 @@ static void mptcp_rps_record_subflows(const stru=
ct mptcp_sock *msk)

[ ... ]

> +	if (!sk_wmem_schedule(sk, overhead))
> +		return -ENOMEM;
> +	zf =3D kzalloc(overhead, GFP_KERNEL_ACCOUNT);
> +	if (!zf)
> +		return -ENOMEM;

[Severity: Low]
Does kzalloc() with GFP_KERNEL_ACCOUNT double-charge this metadata to the
memory cgroup?

sk_wmem_schedule() already charges overhead to the socket's memcg via
mem_cgroup_sk_charge(), and GFP_KERNEL_ACCOUNT charges the same allocation
again as slab memory while ignoring sk->sk_allocation.  Other MPTCP TX
allocations such as mptcp_page_frag_refill() and mptcp_alloc_tx_skb() pass
sk->sk_allocation instead.

[ ... ]

>  static int mptcp_sendmsg(struct sock *sk, struct msghdr *msg, size_t len)
>  {
>  	struct mptcp_sock *msk =3D mptcp_sk(sk);
> +	struct ubuf_info *ubuf =3D NULL;
> +	struct mptcp_data_frag *tail;
>  	struct page_frag *pfrag;
>  	size_t copied =3D 0;
> +	bool zc =3D false;
>  	int ret =3D 0;
>  	long timeo;
> =20
>  	/* silently ignore everything else */
>  	msg->msg_flags &=3D MSG_MORE | MSG_DONTWAIT | MSG_NOSIGNAL |
> -			  MSG_FASTOPEN | MSG_EOR;
> +			  MSG_FASTOPEN | MSG_EOR | MSG_ZEROCOPY;
> =20
>  	lock_sock(sk);
> =20
>  	mptcp_rps_record_subflows(msk);
> =20
> +	if (!sock_flag(sk, SOCK_ZEROCOPY))
> +		msg->msg_flags &=3D ~MSG_ZEROCOPY;
> +
> +	if ((msg->msg_flags & MSG_ZEROCOPY) && len &&
> +	    user_backed_iter(&msg->msg_iter)) {
> +		tail =3D list_last_entry_or_null(&msk->rtx_queue,
> +					       struct mptcp_data_frag, list);
> +		ubuf =3D msg_zerocopy_realloc(sk, len, tail ? tail->ubuf : NULL,
> +					    false);
> +		if (!ubuf) {
> +			ret =3D -ENOBUFS;
> +			goto do_error;
> +		}
> +		zc =3D true;
> +	}

[Severity: Medium]
Can reusing tail->ubuf from msk->rtx_queue delay zerocopy completion
notifications for already-transmitted data?

Unlike TCP's tcp_write_queue_tail(), msk->rtx_queue keeps unacknowledged
dfrags after they have been transmitted on the wire.  Sending buffers
under 512 KiB faster than once per RTT chains each sendmsg() onto the same
ubuf up to msg_zerocopy_realloc()'s 512 KiB / 65534-send limit.

Because __msg_zerocopy_callback() only unaccounts RLIMIT_MEMLOCK and
queues SO_EE_ORIGIN_ZEROCOPY when ubuf's refcount hits zero, completions
for already-ACKed sends stall until the whole chain is ACKed.  Should ubuf
reuse be restricted to unsent tail entries such as mptcp_pending_tail()?

[ ... ]

> @@ -2252,6 +2538,10 @@ static int mptcp_sendmsg(struct sock *sk, struct m=
sghdr *msg, size_t len)
>  	}
> =20
>  	copied =3D sk_stream_error(sk, msg->msg_flags, ret);
> +	if (ubuf) {
> +		net_zcopy_put_abort(ubuf, true);
> +		ubuf =3D NULL;
> +	}
>  	goto out;
>  }

[Severity: Medium]
Can aborting ubuf here corrupt sk->sk_zckey when another thread sends
concurrently while lock_sock(sk) is dropped?

msg_zerocopy_realloc() increments sk->sk_zckey before
mptcp_sendmsg_fastopen(), sk_stream_wait_connect(), and
sk_stream_wait_memory(), all of which release lock_sock(sk) while waiting:

CPU0                              CPU1
mptcp_sendmsg()
  lock_sock(sk)
  msg_zerocopy_realloc()
    /* ubuf1: id=3D0, sk_zckey=3D1 */
  sk_stream_wait_memory()
    release_sock(sk)
                                  mptcp_sendmsg()
                                    lock_sock(sk)
                                    msg_zerocopy_realloc()
                                      /* ubuf2: id=3D1, sk_zckey=3D2 */
                                    /* queues data and returns */
                                    release_sock(sk)
    /* wakes with -ERESTARTSYS */
    lock_sock(sk)
  goto do_error; /* copied =3D=3D 0 */
  net_zcopy_put_abort(ubuf1)
    atomic_dec(&sk->sk_zckey)  <-- sk_zckey becomes 1

ID 0 is then permanently skipped and the next MSG_ZEROCOPY send reuses ID
1, colliding with ubuf2's notification and breaking userspace buffer
tracking.  Deferring msg_zerocopy_realloc() until after the blocking waits
avoids rolling back sk->sk_zckey across a dropped socket lock.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797725557.gi=
t.geliang@kernel.org?part=3D3
