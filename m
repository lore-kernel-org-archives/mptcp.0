Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797969122;
	b=1hD+/y9MuzsL1ns0bk2qOmGEqNU7bhfD4YpusQR/At90GMCzj+MaU5WheS5EuzIdmD+G
	 +WXiTzRLNnLm8j4UE+m2KpJhgYbei6x8VDa/CJV154F18ezfnnxg1wpuRkdzCseVh5hWy
	 lW2y3xgScYMFUha8RQTFwfqQPJ4dKZUd9FWHupUv/s0Uh0mjgZjBn0m/cWjYFCjSd3CM/
	 ADqGvWzu7DEIUMdRoJrBqkCuHq+VJcs4ZpaQOWV4w8mjqO7gwMWbrVGEjJLi0o+GaRKf5
	 77CoQwC4pxUW539+v1uwWTEdMm4YL38So4u6XdyKadZhMfzIIZW24lFEJ4hRSBUdLNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797969122;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=0NEaqnu98wF1ZzH3GyHlpf9g+EtR5HAAtRap8zSGM4M=;
	b=C5rfcQmYN0orv5wR5JT+X15wPS9onwXAlJWD1u81cV59Bi9KYU1DSulWusZKzCYybpfj
	 cx9oYViokaPW1he5fEZxDZ0uptO0GfLra/TrCYp6srs+QLpI6rIj1l++P/iw7340PMxUU
	 9buDuvKCAQMLNCxCfyaJazclLeQzl8ph4HfQzNddRmRd0EuNIEr2KqIvlGCtSjU3VD/Mi
	 1I32wMPrBNMtIelDGO10pqtWdrxmAcFUny4uiL7gH3JWWDdAD5tOf6DQP6QgSYyw9Iy2H
	 cZC6NPbu0wzC04LpeVQnkixuUi8gfzQ6/RTQwMcEFLPKmeilnqhHVRyNaDMnFkB7zhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9vj9MMT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95AAE606A31A
	for <mptcp@lists.linux.dev>; Tue, 22 Dec 2026 19:52:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b9vj9MMT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5B8E61F000D9;
	Tue, 22 Dec 2026 19:52:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797969122;
	bh=0NEaqnu98wF1ZzH3GyHlpf9g+EtR5HAAtRap8zSGM4M=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=b9vj9MMTv4V8a2uL26zaFFaCZbhWYC2HWQa8vPOGU/s+24WukITI9sDoQuw5zvz9e
	 gx3EcH5e9RMvUv7b+MCBPUeij5A6si4OAJ0Kmtg0pp55p4+OLeETKvovsb8Qb6VZ4b
	 x9eMrru/gEaAVnN8RiT7op5yO8gCK9ggQU+Ny/6WJLBGxCDruNgSSbQyYW5UcPk5Ej
	 nc5C33Z+v40BcV8gvlKoAhLq26C+trCPFvHjWlQGbKGRuRZALoiYAKprVEAwmrgQqA
	 xbOFGb6sqDfwS3+/ledmqFU29uTr0YtD6Gg428U8CpLZjTIiewHGWNB+YBHwrP+D65
	 us7Rnjd9uUNiw==
Message-ID: <sashiko-outbox-284899@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in
 subflow_get_info()
Reply-To: sashiko-reviews@lists.linux.dev
To: whipsee@icloud.com, mptcp@lists.linux.dev
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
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
Date: Tue, 22 Dec 2026 19:52:02 +0000

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [High] mptcp: commit Author and Signed-off-by DCO identity mismatch
- [Medium] mptcp: diag: incomplete fix leaves dangling icsk_ulp_data and
  ULP confusion
- [Low] mptcp: diag: Fixes trailer cites b8adb69a7d29 instead of
  5147dfb50832
--

commit 113c365e45fea0df313f89d0baa84c265355aa2d
Author: whipsee@icloud.com <whipsee@icloud.com>

> mptcp: diag: fix use-after-free in subflow_get_info()
>
> tcp_diag_dump() collects the sockets of an ehash bucket under the bucket
> lock, takes a reference on each of them, drops the lock and fills the
> netlink reply afterwards. For a subflow, tcp_diag_get_aux() reads
> icsk_ulp_ops and then calls subflow_get_info().
>
> subflow_get_info() takes the subflow socket lock first and enters the
> RCU read side only after that. If the subflow is closed in between,
> tcp_cleanup_ulp() runs subflow_ulp_release() under the socket lock. That
> queues the context for freeing, but leaves icsk_ulp_data pointing to it.
> tcp_cleanup_ulp() then clears only icsk_ulp_ops.
>
> When the reader waited for the socket lock, or was delayed before it,
> the grace period can end before the reader calls rcu_read_lock(). The
> read side does not protect the context in that case, because the free
> was queued before it started. The reader loads the stale icsk_ulp_data
> and reads freed memory, which is then returned to user space in the
> netlink reply.
>
> Check icsk_ulp_ops again once the lock is held and the RCU read side is
> entered. A cleared pointer means the ULP was already released, so report
> no subflow info, as is done when the context pointer is NULL.
>
> The window is narrow. To reproduce it reliably, add mdelay(1) before
> lock_sock_fast() in subflow_get_info() and dump MPTCP subflows with
> sock_diag while short-lived MPTCP connections are created and closed.
> KASAN then reports, on a kernel with that delay (line numbers include
> the added delay):
>
>  BUG: KASAN: slab-use-after-free in subflow_get_info (net/mptcp/diag.c:40)
>  Read of size 1 at addr ffff888003aa6864 by task poc/38
>
>  Call Trace:
>   <TASK>
>   subflow_get_info (net/mptcp/diag.c:40)
>   tcp_diag_get_aux (net/ipv4/tcp_diag.c:103 net/ipv4/tcp_diag.c:138)
>   inet_sk_diag_fill (net/ipv4/inet_diag.c:333)
>   sk_diag_fill (net/ipv4/tcp_diag.c:284)
>   tcp_diag_dump (net/ipv4/tcp_diag.c:538)
>   __inet_diag_dump (net/ipv4/inet_diag.c:823)
>   netlink_dump (net/netlink/af_netlink.c:2366)
>   __netlink_dump_start (net/netlink/af_netlink.c:2481)
>   inet_diag_handler_cmd (net/ipv4/inet_diag.c:983)
>   netlink_rcv_skb (net/netlink/af_netlink.c:2591)
>   netlink_unicast (net/netlink/af_netlink.c:1342)
>   netlink_sendmsg (net/netlink/af_netlink.c:1927)
>   __sys_sendto (net/socket.c:816)
>
>  Allocated by task 46:
>   subflow_create_ctx (net/mptcp/subflow.c:1938)
>   subflow_ulp_init (net/mptcp/subflow.c:2077)
>   tcp_set_ulp (net/ipv4/tcp_ulp.c:150)
>   mptcp_subflow_create_socket (net/mptcp/subflow.c:1899)
>
>  Freed by task 12:
>   kvfree_rcu_cb (mm/slub.c:6897)
>   rcu_core (kernel/rcu/tree.c:2919)
>   handle_softirqs (kernel/softirq.c:669)
>
>  Last potentially related work creation:
>   call_rcu (kernel/rcu/tree.c:3395)
>   mptcp_subflow_free_ctx (net/mptcp/protocol.h:819)
>   tcp_cleanup_ulp (net/ipv4/tcp_ulp.c:124)
>   tcp_v4_destroy_sock (net/ipv4/tcp_ipv4.c:2491)
>   inet_csk_destroy_sock (net/ipv4/inet_connection_sock.c:1305)
>   __tcp_close (net/ipv4/tcp.c:3319)
>   __mptcp_close_ssk (net/mptcp/protocol.c:2764)
>
> Fixes: b8adb69a7d29 ("mptcp: fix lockless access in subflow ULP diag")

[Severity: Low]
Should this cite 5147dfb50832 ("mptcp: allow dumping subflow context to
userspace") instead of b8adb69a7d29 ("mptcp: fix lockless access in subflow
ULP diag")?

b8adb69a7d29 only added lock_sock_fast() around the existing rcu_read_lock()
section in subflow_get_info().  The use-after-free already existed when
5147dfb50832 introduced subflow_get_info(), because subflow_ulp_release()
freed the context with kfree_rcu() without clearing icsk_ulp_data while
subflow_get_info() only entered RCU after being called without the socket
lock.

> Assisted-by: Claude:claude-sonnet-5-5
> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>

[Severity: High]
The Author header (whipsee@icloud.com <whipsee@icloud.com>) puts an email
address in the name field and does not match the Signed-off-by trailer.
Under Documentation/process/submitting-patches.rst, the patch author needs a
known identity and a matching Signed-off-by trailer (for example, by fixing
git Author or adding an in-body From: header).

> diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
> index 70cf9ebce8338..a6827245b9db5 100644
> --- a/net/mptcp/diag.c
> +++ b/net/mptcp/diag.c
> @@ -29,6 +29,13 @@ static int subflow_get_info(struct sock *sk, struct sk=
_buff *skb, bool net_admin
> =20
>  	slow =3D lock_sock_fast(sk);
>  	rcu_read_lock();
> +	/* tcp_cleanup_ulp() clears icsk_ulp_ops after subflow_ulp_release()
> +	 * queued the context for freeing, but leaves icsk_ulp_data dangling.
> +	 */
> +	if (!inet_csk(sk)->icsk_ulp_ops) {
> +		err =3D 0;
> +		goto nla_failure;
> +	}
>  	sf =3D rcu_dereference(inet_csk(sk)->icsk_ulp_data);
>  	if (!sf) {
>  		err =3D 0;

[Severity: Medium]
Does checking only !inet_csk(sk)->icsk_ulp_ops here leave both a dangling
icsk_ulp_data pointer for other readers and a ULP type confusion race in
subflow_get_info()?

subflow_ulp_release(), mptcp_subflow_drop_ctx(), and __mptcp_close_ssk() all
call mptcp_subflow_free_ctx() without unpublishing icsk_ulp_data via
rcu_assign_pointer(icsk->icsk_ulp_data, NULL).  Working around the stale
pointer only in subflow_get_info() leaves other readers such as
bpf_mptcp_sock_from_subflow() exposed to use-after-free after
tcp_cleanup_ulp().

In addition, checking only that icsk_ulp_ops is non-NULL does not verify
that it still refers to MPTCP's subflow_ulp_ops.  On passive MPTCP fallback,
subflow_syn_recv_sock() hashes the child socket into ehash before falling
back, mptcp_stream_accept() hands it to userspace as a plain TCP socket, and
an unprivileged user can attach another ULP such as tls:

CPU0                              CPU1
subflow_syn_recv_sock()
  tcp_v4_syn_recv_sock()
    inet_ehash_nolisten()
                                  tcp_diag_get_aux()
                                    ops =3D icsk->icsk_ulp_ops
                                    subflow_get_info()
  mptcp_subflow_drop_ctx()
    subflow_ulp_fallback()
mptcp_stream_accept()
setsockopt(..., TCP_ULP, "tls")
                                    lock_sock_fast(sk)
                                    icsk->icsk_ulp_ops !=3D NULL
                                    sf =3D icsk->icsk_ulp_data
                                      <-- reads tls_context as subflow ctx

subflow_get_info() then exports fields read from struct tls_context to
userspace.  Clearing icsk_ulp_data with rcu_assign_pointer(..., NULL) before
mptcp_subflow_free_ctx() and verifying icsk_ulp_ops still belongs to MPTCP
(for example, icsk_ulp_ops->get_info =3D=3D subflow_get_info) would close b=
oth
gaps.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/05080F67-977C-44E5-=
B1DB-D95F84CE93B3@icloud.com?part=3D1
