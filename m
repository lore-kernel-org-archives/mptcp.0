Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798764719;
	b=H9Y5uihfmgBJQ6HRJNUvqJB9NdNYXN+lOx541GioD22OkYjX6LeFT8IF5XXLyQS1NGgR
	 3N0u58wIt9ywUb3OUsg1CufOWL4PMtWQZTwTPzpjXAk5O2suTJgO4+SQH00FNtL9WyUU5
	 u5yKc7rFfUU2lSletL/DrVLflnW/UYJXhu6MVIkUHCNXmRPAayMygL7LMI06pV3TcOBg9
	 LxE3gxWbuVfo8AcfCTtNUI+zLhXMr5FMLOKW55UYDwwWKxWbaF9XOdlRuG/S/Xqv1aPJw
	 Xn+7gmpjjWu3xXlMVXYns30uS4cyOEpNiAGDRY6KBePAo+ztuHDd6Nhkv5RlRVm/W8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798764719;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=lZ1jcfIqfxdXBiMn3wQ/y7THuF7XRRvX+06+PDtGCiU=;
	b=o+cJ7UpOIacuQjABjLj7eigwVo8F3h/dU7QvzqPkMubzmGBsvw0vtyutgcKHnLpZzrE7
	 FGlI+dieqifOJszDgmSz/GnN2jhv69YnLPBcOvKl5y6qFqVKC3CqXJvXvsTX/PuLbrsCB
	 wDGEoitFn+ddM8wI9vpWvDu6TQfV7xYcDohfnYE7E4jVsGNxY08CPZztdG6h24gKfAdZY
	 sdPqF6jw13lW2kZQtyDH9zIhCi5vtlJtmdZ2hdAcP6Ne6PF2Er8L2Gv1UqEA8E9U8R1Tq
	 yMsM2znXKQ/CYnlvkxJ1ze2yZHf2mza22zD1zAVIBrAJr+OgLD9AitTYqunwhTZ1jRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWszGso5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72A2A606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 00:51:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hWszGso5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0200F1F000CA;
	Fri,  1 Jan 2027 00:51:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798764719;
	bh=lZ1jcfIqfxdXBiMn3wQ/y7THuF7XRRvX+06+PDtGCiU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=hWszGso5MpY+xqfS4h/eksFi61I3f0AMUR7wTDJajOSDdowhmRoMYMC0rjXkdTXlF
	 u7CsWOCONc7Vha5aZY19imYpeVH6WRA1aQ/gVLnYBDw2oQYEyyXJ1M6oKis/p34mdL
	 PCkWYT0n6M0Sec02I852TPiF2n6NqkpJyMTkaiRzDaXfPdT+NqlEamvpEOCyXZXsRP
	 aJx8KBR7AIcW6gsu3xuedGL92UMLrk1Pu5K2+e+3dnjq48b8ntx8G8jJIf++O6Phxd
	 +AEJDqJJ2nzHZEBO+wPuYg8l7mwnF11+iAzSzVrLjQke/C0juFhbc/q/oK24MwJWIC
	 VIvkQBVUeZaWA==
Subject:
 Re: [PATCH mptcp-net v2 2/8] mptcp: don't drop small skbs in the backlog
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Fri, 01 Jan 2027 00:51:58 +0000
Message-ID: <179876471860.3131.14347387138744177792@kernel.org>
In-Reply-To: <20261230-mptcp-rcv-small-skbs-v2-2-13c35b87e269@kernel.org>
References: <20261230-mptcp-rcv-small-skbs-v2-2-13c35b87e269@kernel.org>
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

- [Low] mptcp_max_rcvbuf() (net/mptcp/protocol.c:304) adds a lockless
  READ_ONCE(sk->sk_userlocks), but the writers of this field still use…
- [Low] mptcp: data race on sk_memcg during accept() in
  mptcp_max_rcvbuf()

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but __mptcp_space()
  (net/mptcp/protocol.h:451) computes sk_rcvbuf - backlog_len -…

--

mptcp: don't drop small skbs in the backlog

This commit raises the point at which skbs are dropped from the MPTCP
backlog while the socket is owned by the user. A new helper,
mptcp_max_rcvbuf(), returns the value sk_rcvbuf could be raised to, up to
tcp_rmem[2], and __mptcp_add_backlog() now only drops an skb when
backlog_len is above that value as well. mptcp_clamp_window() is converted
to use the same helper.

> diff --git a/net/mptcp/protocol.c b/net/mptcp/protocol.c
> index bc24c6354e2b3..8423cebd9844c 100644
> --- a/net/mptcp/protocol.c
> +++ b/net/mptcp/protocol.c
> @@ -297,16 +297,24 @@ static bool mptcp_can_ingest(const struct sock *sk)
>  	       __mptcp_check_fallback(mptcp_sk(sk));
>  }
>  
> +static int mptcp_max_rcvbuf(const struct sock *sk)
> +{
> +	int rcvbuf = READ_ONCE(sk->sk_rcvbuf);
> +
> +	if (READ_ONCE(sk->sk_userlocks) & SOCK_RCVBUF_LOCK ||

[Severity: Low]
Should the writers of sk_userlocks use WRITE_ONCE() to pair with this new
lockless READ_ONCE() in mptcp_max_rcvbuf()?

The new caller, __mptcp_add_backlog(), runs when the msk is owned by another
context, so it can overlap with a setsockopt() on the same msk:

CPU0
setsockopt(SO_RCVBUF)
  sock_setsockopt()
    __sock_set_rcvbuf()
      sk->sk_userlocks |= SOCK_RCVBUF_LOCK;

CPU1
mptcp_data_ready()
  __mptcp_move_skbs_from_subflow()
    __mptcp_add_backlog()
      mptcp_max_rcvbuf()
        READ_ONCE(sk->sk_userlocks)

CPU0 owns the socket but doesn't hold the slock, so the mptcp_data_lock()
taken on CPU1 doesn't serialize the two accesses.

SO_SNDBUF has the same plain update in net/core/sock.c:sk_setsockopt():

	sk->sk_userlocks |= SOCK_SNDBUF_LOCK;

There is no functional damage expected here: sk_userlocks is a u8, and a
stale value only affects one backlog decision. But could strict KCSAN
configurations report this as a data race?

> +	    tcp_under_memory_pressure(sk) ||
> +	    sk_memory_allocated(sk) >= sk_prot_mem_limits(sk, 0))
> +		return rcvbuf;
> +
> +	return max(rcvbuf, READ_ONCE(sock_net(sk)->ipv4.sysctl_tcp_rmem[2]));
> +}
> +

[Severity: Low]
Can this tcp_under_memory_pressure() call race with the assignment of
sk->sk_memcg during accept()?

With the new call from __mptcp_add_backlog(), mptcp_max_rcvbuf() runs
while the msk is owned by another context. For a passive connection,
that owner can be mptcp_stream_accept(), which sets sk_memcg on the new
msk after the initial subflow is already able to receive data:

CPU0
mptcp_stream_accept()
  lock_sock(newsk)
  __inet_accept()
    mem_cgroup_sk_alloc(newsk)
      sk->sk_memcg = memcg;

CPU1
mptcp_data_ready()
  __mptcp_move_skbs_from_subflow()
    __mptcp_add_backlog()
      mptcp_max_rcvbuf()
        tcp_under_memory_pressure()
          mem_cgroup_sk_enabled()
            mem_cgroup_from_sk()
              return sk->sk_memcg;
          mem_cgroup_sk_under_memory_pressure()

CPU0 owns the socket but doesn't hold the slock, so the
mptcp_data_lock() taken on CPU1 doesn't serialize the two accesses. Both
the store in mem_cgroup_sk_alloc() and the loads in mem_cgroup_from_sk()
are plain, and the loaded pointer is then dereferenced in
mem_cgroup_sk_under_memory_pressure().

Before this patch, it looks like tcp_under_memory_pressure() was not
called on an msk owned by another context: mptcp_clamp_window() needs
the socket to be owned by the caller.

No crash is expected in practice: sk_memcg only goes from NULL to a
memcg already pinned by css_tryget(), and aligned pointer accesses are
not torn on the supported architectures. The window is also narrow, as
the backlog has to go over the limit between lock_sock() and the end of
mem_cgroup_sk_alloc(), with the accepting task in a non-root memcg. But
KCSAN could report this as a data race.

Would it make sense to annotate these accesses, with a WRITE_ONCE() in
mem_cgroup_sk_alloc() and a READ_ONCE() in mem_cgroup_from_sk()? Or
would you prefer to avoid looking at the memcg from the backlog path
when the msk is owned by someone else?

[ ... ]

> @@ -791,7 +799,8 @@ static void __mptcp_add_backlog(struct sock *sk,
>  	limit = READ_ONCE(sk->sk_rcvbuf);
>  	limit += (limit >> 1) + 64 * 1024;
>  	limit = min_t(u64, limit, UINT_MAX);
> -	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk)) {
> +	if (msk->backlog_len > limit && !__mptcp_check_fallback(msk) &&
> +	    msk->backlog_len > mptcp_max_rcvbuf(sk)) {

[Severity: Low]
This is a pre-existing issue, but can the subtraction in __mptcp_space() wrap
to a large positive value when backlog_len gets this big?

net/mptcp/protocol.h:__mptcp_space() {
	return mptcp_win_from_space(sk, READ_ONCE(sk->sk_rcvbuf) -
				    READ_ONCE(mptcp_sk(sk)->backlog_len) -
				    sk_rmem_alloc_get(sk));
}

backlog_len is a u32, so this is computed in unsigned arithmetic and then
converted to int. If backlog_len + sk_rmem_alloc - sk_rcvbuf exceeds 2^31,
the result becomes positive, and __tcp_select_window() can advertise a
non-zero window while the socket is over its limits.

This was already reachable before this patch with a large enough sk_rcvbuf,
via the 1.5 * sk_rcvbuf + 64 KB limit. The new ceiling extends it to smaller
sk_rcvbuf values when tcp_rmem[2] is within about one skb truesize of
INT_MAX, because the check above is done before delta is added to
backlog_len.

For example, while the backlog is being spooled:

  sk_rcvbuf     = 1073741824
  backlog_len   = 2147483648
  sk_rmem_alloc = 1073743872

  computed space = +2147481600

Both mptcp_move_skbs() and mptcp_release_cb() only subtract the moved sizes
from backlog_len after the loop, so skbs already moved are counted in both
backlog_len and sk_rmem_alloc until then:

	WRITE_ONCE(msk->backlog_len, msk->backlog_len - moved);

This needs an extreme tcp_rmem[2] setting, and the effect looks limited to a
transient, too large receive window, with the extra data possibly dropped and
retransmitted.

Would it make sense to do this computation in a signed 64-bit type and clamp
the result before passing it to mptcp_win_from_space()?

>  		__MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_BACKLOGDROP);
>  		kfree_skb_reason(skb, SKB_DROP_REASON_SOCKET_BACKLOG);
>  		return;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-rcv-small-skbs-v2-0-13c35b87e269%40kernel.org
