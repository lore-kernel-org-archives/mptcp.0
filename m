Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883337;
	b=0J/Oi+ZK6X0/U0Y5QhiN6HaNFDM4p0G7FJAMHtutaDKT5ICBG1ax0MSbf89wMXhQJBwX
	 KPqNerMqeLud9oGohzSbaOZMjeDu8hupV13X0hsqPGxZp908oQYLrkFkiZwlzs+HJ3h+F
	 BXVpoEsGTg1hMZoPasREfcgju0xbP+5+TA5lRa5ULfbIwJPO0Zv0t0ojN5H7VeoznMrd8
	 d71jf088NHUhQVhSpsNkD7eK+btj1FsGQQ6OQkgDDwpIYbMS8S4AkjyPWXMBFzBefVmgm
	 BxS6pMyECSjm8AO476ouUqfJORykqK2uie9L1iEmg2yLj+Uum0PyhqafNz+QPP3gnJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883337;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=0wgApcz0FVlFgh/Q7Pa8Z+PJmwmWLldQjYNJjYC9TjU=;
	b=Vtxz/gxjozZtmlw+ccWTFMDUA1zMRq84PTTLeTPYW72x4kxAVCFnYaw0W/DQ4EznJxyW
	 6o1nxW8ygusrvtFJIqV0TZSDXqTF0zQPw/DWhCLFspU5m2crc5IlioNRUbHcip+EBDamh
	 F3/rXsFkrsPgeggG2Y+vVr6qBXmD221Kf4mASqH3y2A7OlVronnZsdRuzFsONq+y0KvoH
	 6C5VuKffFOt1efjIS67sRw5FdwO868Ywd2YD1qPfnYgoC/L7zxhe0M+KxHDYk9GXNGBe5
	 qRpVUsbTZ6KwpqZocRLrvg91KFvjxmJaiJBSJSeNSJoOJX15CvKNC8wMmQFW65HVjMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrHB60vR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B311606A33E;
	Mon, 21 Dec 2026 20:02:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KrHB60vR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2EB341F000DA;
	Mon, 21 Dec 2026 20:02:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797883337;
	bh=0wgApcz0FVlFgh/Q7Pa8Z+PJmwmWLldQjYNJjYC9TjU=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=KrHB60vRosydx6Z5csMZQpEnCmhmNznrNp9XIuFtFZqRNH+pmFCVuJ6v3GZCqQDSH
	 BKwHAhP82Jeptkcqxwi8jYHAjy33X5ruHU8qIftcax5leJIweeOn4/FvgODahKqpkd
	 S9Yq17oR9g82af62p2BCcCwVvlyUXE+Co4sNI9m/cXMrCVDWVdmCsusJ/mP0nmC7rt
	 7DEX3OCqQYrYzQC5GWCeJHdB0TQrlTSI3ERURfdgoC+tYztAtrjzEaamSOtdjlh4RS
	 BzkOIgXuaGvZMbFxdo07znEIqhtilniy3pxeIGwVB7hGv7wfpuk44CMwDUGI4xQpWS
	 FIZMwSbFjEAyw==
Subject:
 Re: [PATCH mptcp-net] mptcp: diag: do not dump a released subflow context
From: netdev-bot+sashiko@kernel.org
To: matthewmckeever767@gmail.com
Cc: matttbe@kernel.org, martineau@kernel.org, geliang@kernel.org,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, horms@kernel.org, dcaratti@redhat.com,
 netdev@vger.kernel.org, mptcp@lists.linux.dev
Date: Mon, 21 Dec 2026 20:02:15 +0000
Message-ID: <179788333568.3133.10360915352910642841@kernel.org>
In-Reply-To: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
References: <20261217194500.1004935-1-matthewmckeever767@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 1 · Medium: 0 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [High] The new check in subflow_get_info() (net/mptcp/diag.c) only
  tests whether some ULP is still attached.

--

mptcp: diag: do not dump a released subflow context

This commit adds a check of icsk_ulp_ops in subflow_get_info(), done with
the subflow socket lock held. The goal is to avoid dumping a subflow
context that tcp_cleanup_ulp()->subflow_ulp_release() freed while a diag
dump was running.

> diff --git a/net/mptcp/diag.c b/net/mptcp/diag.c
> index 70cf9ebce8338..8edcaac0a6805 100644
> --- a/net/mptcp/diag.c
> +++ b/net/mptcp/diag.c
> @@ -30,7 +30,10 @@ static int subflow_get_info(struct sock *sk, struct sk_buff *skb, bool net_admin
>  	slow = lock_sock_fast(sk);
>  	rcu_read_lock();
>  	sf = rcu_dereference(inet_csk(sk)->icsk_ulp_data);
> -	if (!sf) {
> +	/* icsk_ulp_data is not always cleared when the context is released,
> +	 * but icsk_ulp_ops is, with the subflow lock held.
> +	 */
> +	if (!sf || !inet_csk(sk)->icsk_ulp_ops) {

[Severity: High]
Does a non-NULL icsk_ulp_ops show that sf is still an MPTCP subflow
context? The check only tests that some ULP is attached. It does not
test that the ULP is still MPTCP.

tcp_diag_get_aux() reads the ops without the socket lock and later calls
get_info() through that saved pointer:

net/ipv4/tcp_diag.c:tcp_diag_get_aux() {
    ...
	ulp_ops = icsk->icsk_ulp_ops;
	if (ulp_ops) {
		err = tcp_diag_put_ulp(skb, sk, ulp_ops, net_admin);
    ...
}

On the passive side, a peer can send an MP_CAPABLE SYN and then a third
ACK without the MPC option. The child is already in ehash with
subflow_ulp_ops at that point, so diag can read those ops. Then:

subflow_syn_recv_sock()
  fallback:
    mptcp_subflow_drop_ctx(child)
      subflow_ulp_fallback()
        icsk->icsk_ulp_ops = NULL;
        rcu_assign_pointer(icsk->icsk_ulp_data, NULL);
        tcp_sk(sk)->is_mptcp = 0;

mptcp_stream_accept() then takes the tcpfallback branch and gives the
application a plain TCP socket. A kTLS server would then call
setsockopt(TCP_ULP, "tls"). __tcp_set_ulp() allows this because
icsk_ulp_ops is NULL:

__tcp_set_ulp()
  tls_init()
    tls_ctx_create()
      rcu_assign_pointer(icsk->icsk_ulp_data, ctx);
  icsk->icsk_ulp_ops = ulp_ops;

Suppose the delayed diag thread resumes in subflow_get_info() after this.
sf then points to a struct tls_context, and icsk_ulp_ops holds the TLS
ops, so the new check passes.

The tls_context is then read as a struct mptcp_subflow_context. The bytes
at the token, remote_token, flags, remote_id and local_id offsets go into
the netlink reply. With net_admin set, map_seq, rel_write_seq,
ssn_offset and the other seq fields go in too.

At those offsets, tls_context holds kernel pointers: priv_ctx_tx/rx, the
iv and rec_seq pointers, the tx_lock wait_list, sk_proto and sk.
INET_DIAG_INFO dumps do not need CAP_NET_ADMIN, so an unprivileged reader
could get parts of those pointers.

The same type confusion was possible before this patch, and it comes
from the same stale icsk_ulp_ops read. This new re-check is meant to
handle that stale read, though.

Could the re-check test which ULP is attached instead of only testing for
NULL? One option is to compare inet_csk(sk)->icsk_ulp_ops->get_info with
subflow_get_info. Another is to also require sk_is_mptcp(sk), since
subflow_ulp_fallback() clears is_mptcp.

>  		err = 0;
>  		goto nla_failure;
>  	}

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261217194500.1004935-1-matthewmckeever767%40gmail.com
