Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798185182;
	b=DVjIwPuIkYn2c28ZXK5/yQ9tgOuMImSzWNkf1EKBakonQEqGktmuD8SsWrIVMikAyhrw
	 BXP8mMwCZwgs/r9j9GEPpKjLElcgiMnkIkqDiMmwP6qz7Tj+jImo4YhCDO756DBRt2n5n
	 T+juGnZoJuXMXXqiBCos5Sx7fa8yyF5EqSlNa/Wh1kfV9hTQAtujUwAQ1culz67HY6MzA
	 DXp3Jls9ACHHRd06BsHupr0cAUMUj9/KLYNNa3c/Y6fkQr2BPkjhC1+nrbNvBOApniGhZ
	 OF9SPvoaTM6Oow3NHQG4kiaOQ0DL8Ru38ucxHncj/jLmz2oh0aFKB88/cJq2UqQrfmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798185182;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=LiEw+3EHGLCVqLPLT0vvlsleQuWgUW7n8qq8zGdAd0k=;
	b=qbhVH5Gkxqa4PQNSl92KGOmZICPUK+SrgENj/M7V31fwlUzcoqsHv6/hMr6a2Nycy3+P
	 SANi5QCoPR1yfpupTFbjS+aVPKqms7GrLMpUwehu6wEORip62AblfwEfG3u7hlz/QSHtu
	 hzv2b09dQWvscwOMUpZpulmpqb5hxairLDT8SVIGuqCf7Wgvoj/Gb41cw/esnBphIkJZX
	 +EAZCqqcxUgvbw2kJz7LbqF4GYP7l1TTNQ1IZZUzIoHHe1IVAZRLhhEii/MIABwIBnXOT
	 IX3qD6eY0Zyp+bDQ9b5z6eHTS4PYjLRtOJg/LAmQbJRi1Lt24VGkNrt5RREeCddajmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEiXV6lB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCB8606A31F;
	Fri, 25 Dec 2026 07:53:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SEiXV6lB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 992791F000D9;
	Fri, 25 Dec 2026 07:53:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798185182;
	bh=LiEw+3EHGLCVqLPLT0vvlsleQuWgUW7n8qq8zGdAd0k=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=SEiXV6lBB6pDJtmfoMpBbCpfxZ9ETCm26HTBCoZU6r7PcIbMU5em9DTUFU2bbBm9+
	 2RjcsYVIea5PIDhBDrL901rWu8oOrH/4AvDmCuiqwtmotFqgjUYuZEALP9IfTz1KEr
	 Y7sioVqoQfFIQrhgHWSBGcKvobn7LxrG0PSvdH/WL3TAnbMmjlHb8xtj+sEJz+yAHZ
	 YGvvHLrC9ig6rxEcvDShAV8LGiyalqj938sVGHjkwQTS6NHBDWNEBujg6vuHn9tpXz
	 IyuPlDpl88R/e4cd/PolACu8vU5iuBhME/NIqR8N+1+shvA3888DBz3IO4RYIiLTAE
	 o53aH0qAU8Cmg==
Subject: Re: [PATCH net] mptcp: diag: fix use-after-free in subflow_get_info()
From: netdev-bot+sashiko@kernel.org
To: whipsee@icloud.com
Cc: netdev@vger.kernel.org, mptcp@lists.linux.dev, matttbe@kernel.org,
 martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org
Date: Fri, 25 Dec 2026 07:53:01 +0000
Message-ID: <179818518116.179043.2907863108809941472@kernel.org>
In-Reply-To: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
References: <05080F67-977C-44E5-B1DB-D95F84CE93B3@icloud.com>
X-sashiko-severity: High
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

Thank you for your contribution! Sashiko AI review found 5 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 1 · Low: 3

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The re-check added to subflow_get_info() (net/mptcp/diag.c) only
  tests whether icsk_ulp_ops is NULL.
- [Medium] mptcp: diag: incomplete fix leaves dangling icsk_ulp_data and
  ULP confusion
- [Low] The commit author is recorded as 'whipsee@icloud.com
  <whipsee@icloud.com>'.
- [Low] The new comment in subflow_get_info() (net/mptcp/diag.c:32-34)
  says tcp_cleanup_ulp() clears icsk_ulp_ops "after…
- [Low] mptcp: diag: Fixes trailer cites b8adb69a7d29 instead of
  5147dfb50832

--

mptcp: diag: fix use-after-free in subflow_get_info()

The patch re-checks icsk_ulp_ops in subflow_get_info() once the subflow
socket lock is held and the RCU read side has been entered. If the ULP
has already been released it reports no subflow info, which prevents a
use-after-free of the mptcp_subflow_context when a sock_diag dump runs
concurrently with a subflow close.

> Author: whipsee@icloud.com <whipsee@icloud.com>
[ ... ]
> Signed-off-by: Mihalis Haatainen <mihalis.haatainen@bountyy.fi>

[Severity: Low]
The Author name field is an email address, not a real name. It also does
not match the only Signed-off-by, so the recorded author has no matching
sign-off.

checkpatch reports this as a From:/Signed-off-by: email mismatch.

Could the patch carry an in-body "From: Mihalis Haatainen
<mihalis.haatainen@bountyy.fi>" line, or a Signed-off-by from the actual
author identity?

> diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
> index 70cf9ebce8338..a6827245b9db5 100644
> --- a/net/mptcp/diag.c
> +++ b/net/mptcp/diag.c
> @@ -29,6 +29,13 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
>  
>  	slow = lock_sock_fast(sk);
>  	rcu_read_lock();
> +	/* tcp_cleanup_ulp() clears icsk_ulp_ops after subflow_ulp_release()
> +	 * queued the context for freeing, but leaves icsk_ulp_data dangling.
> +	 */

[Severity: Low]
Is b8adb69a7d29 the right commit for the Fixes tag?

That commit only wrapped the existing rcu_read_lock() section in
subflow_get_info() with lock_sock_fast() and unlock_sock_fast(). Waiting
for the socket lock makes the window wider, but it does not create it.

As far as I can tell, the race already existed when subflow_get_info()
was added in 5147dfb50832 ("mptcp: allow dumping subflow context to
userspace"):

- The diag dump dropped the ehash bucket lock after taking a socket
  reference.
- It then called sk_diag_fill() -> tcp_diag_get_aux() ->
  subflow_get_info() outside of any RCU read side.
- subflow_ulp_release() freed the context with kfree_rcu() without
  clearing icsk_ulp_data.
- subflow_get_info() only entered rcu_read_lock() after it was called.

Any preemption or delay before rcu_read_lock() lets the grace period
complete. That is the same race the reproducer in the commit message
forces with mdelay().

Should the tag be the following, so that the fix also reaches the older
stable branches?

Fixes: 5147dfb50832 ("mptcp: allow dumping subflow context to userspace")

[Severity: Low]
This isn't a bug, but the comment only covers one of the free paths.

In subflow_ulp_release(), the context is freed only conditionally:

net/mptcp/subflow.c:subflow_ulp_release() {
    ...
	release = ctx->disposable || list_empty(&ctx->node);
    ...
	if (release)
		mptcp_subflow_free_ctx(ctx);
}

When release is false, nothing is queued. tcp_cleanup_ulp() still clears
icsk_ulp_ops, and the context is freed later by __mptcp_close_ssk():

net/mptcp/protocol.c:__mptcp_close_ssk() {
    ...
	if (!inet_csk(ssk)->icsk_ulp_ops) {
		WARN_ON_ONCE(!sock_flag(ssk, SOCK_DEAD));
		mptcp_subflow_free_ctx(subflow);
    ...
}

There is also the fallback path. There, subflow_ulp_fallback() clears
both icsk_ulp_ops and icsk_ulp_data before mptcp_subflow_drop_ctx() frees
the context.

The check itself works for all three cases. Could the comment say that a
NULL icsk_ulp_ops means the context has been released, or handed to
__mptcp_close_ssk() or the fallback path for freeing?

> +	if (!inet_csk(sk)->icsk_ulp_ops) {
> +		err = 0;
> +		goto nla_failure;
> +	}
>  	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);

[Severity: Medium]
This closes the window in subflow_get_info(), but the root cause seems
to be in the MPTCP free paths. Other readers of icsk_ulp_data are still
exposed.

icsk_ulp_data is an __rcu pointer. subflow_ulp_fallback() and
tls_sk_proto_close() both unpublish it with
rcu_assign_pointer(icsk->icsk_ulp_data, NULL) before the context goes
away. The other paths that end in mptcp_subflow_free_ctx(), and so in
kfree_rcu(), do not:

- subflow_ulp_release() when release is true
- mptcp_subflow_drop_ctx() when icsk_ulp_ops is already NULL
- __mptcp_close_ssk() when icsk_ulp_ops is already NULL

In each case icsk_ulp_data keeps pointing at memory that is queued for
freeing, while sk_is_mptcp() stays true. Anything that reaches the
context through mptcp_subflow_ctx() after tcp_cleanup_ulp() can still
read freed memory.

bpf_mptcp_sock_from_subflow() is one example. It only checks
sk_is_mptcp() before dereferencing mptcp_subflow_ctx(sk)->conn, and it
is reachable from tracing programs via bpf_skc_to_mptcp_sock().

Would it be better to clear icsk_ulp_data with rcu_assign_pointer()
right before each of those mptcp_subflow_free_ctx() calls? In
subflow_ulp_release() it would have to stay set when release is false,
because the context is still alive until __mptcp_close_ssk() frees it.
With that change, the existing !sf check here would already cover the
closed subflow case.

Fixing the free paths alone would not be enough for subflow_get_info(),
though. A non-NULL icsk_ulp_ops does not mean the ULP is still MPTCP.
After a passive MP_CAPABLE fallback, the child can be accepted as plain
TCP and get tls or espintcp installed.

A reader that sampled &subflow_ulp_ops earlier would then export a
struct tls_context or struct espintcp_ctx as if it were a struct
mptcp_subflow_context. The ULP identity check is still needed on top of
fixing the free paths.

[Severity: High]
Is a NULL check on icsk_ulp_ops enough here? It confirms that some ULP is
installed, but not that the ULP is still MPTCP.

tcp_diag_get_aux() reads icsk_ulp_ops without the socket lock. If it sees
&subflow_ulp_ops, it calls subflow_get_info() through tcp_diag_put_ulp().

A passive MP_CAPABLE child can be hashed with the MPTCP ULP and then
fall back to plain TCP:

subflow_syn_recv_sock()
  listener->icsk_af_ops->syn_recv_sock()
    tcp_v4_syn_recv_sock()
      inet_ehash_nolisten()       <- child visible to diag, MPTCP ops
  fallback:  (e.g. third ACK without MPC, or mptcp_sk_clone_init() fails)
  mptcp_subflow_drop_ctx(child)
    subflow_ulp_fallback()
      icsk->icsk_ulp_ops = NULL;
      rcu_assign_pointer(icsk->icsk_ulp_data, NULL);

mptcp_stream_accept() then takes the tcpfallback branch and returns the
socket to user space with plain TCP ops.

After that, setsockopt(TCP_ULP, "tls") can succeed. The only guard in
__tcp_set_ulp() is:

	err = -EEXIST;
	if (icsk->icsk_ulp_ops)
		goto out_err;

tls_ctx_create() then publishes a tls_context:

	rcu_assign_pointer(icsk->icsk_ulp_data, ctx);

and icsk_ulp_ops becomes &tls_ulp_ops.

Suppose a sock_diag reader saw &subflow_ulp_ops before the fallback and
was delayed until after TLS was installed. The commit message relies on
the same kind of delay before lock_sock_fast(). The reader would pass the
new !icsk_ulp_ops check and the !sf check.

It would then read the struct tls_context as a struct
mptcp_subflow_context. The bit flags, remote_token, token, remote_id and
local_id would go to user space as MPTCP attributes. With CAP_NET_ADMIN,
so would rel_write_seq, map_seq, map_subflow_seq, ssn_offset and
map_data_len. Some of those offsets may also be past the end of the TLS
allocation.

Would it be safer to check the identity of the ULP? Some options:

- compare icsk_ulp_ops against &subflow_ulp_ops
- compare icsk_ulp_ops->get_info against subflow_get_info
- compare the name, the way mptcp_diag.c does:

	if (!ctx || strcmp(inet_csk(sk)->icsk_ulp_ops->name, "mptcp"))

>  	if (!sf) {
>  		err = 0;

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/05080F67-977C-44E5-B1DB-D95F84CE93B3%40icloud.com
