Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798089152;
	b=HjQWRSp0OmGO7bni0qqs3WHiFwn4yxlXY1xQCCWoc2HgBRpBkbVH3uquR7B/Ab6G3Vzf
	 gXVxM3dXueFxLdDV1JSssDqbusG17/0ZFSQscWgLXh3GZT5MUuz3/kKWtNGtZ4I1xBu3N
	 VwmKx9ovDHgR5oZISqSAL2ceesWKJ2fCUaPxUHub6dOOkVEsmY+4DlfvtzNsRVPA6A/y/
	 NOTOZ9R6CL15Cqymo1BYjrAadDtX3KFKAq83HRdGSwnXXQt/NBovGEWWMEz/Hsf5FCCLf
	 FV7RvHd0RuMulGo6bVG2eh+1TQa9HiQAMsc83D19x59us6z7W48jJX80BUSvg2eRG2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798089152;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=u4Jm1MH5NjUZwqRgkY9jzlbMCR+arkg9tP13a173Crw=;
	b=nsIfFYRAiI6ROtyQCJgHraj6EEFqHSwoq0Dvmorgb0BjjD7jChI9oGOoh3LFk5HM62TT
	 jwiqkCCaTukHDHNEYAs8O/JsctwYPTPUn7oVhYZ5Az68YzaBY4/qvV+t4fDWgO5uLqqc0
	 hWiHghHNsh3I6qGKvFJ00b/8PHXHpqQNvRwelD3I5kYjauEYhA7sl5GcWoLbsrOkloIU1
	 7N0SHv47GMmfLydOv8WdTjh/urhsG+tpBbGqn3Z5Opsc9Kc4EeXKuIMIU024XBKpbdzoH
	 twrCWSiRTyeuJ6xw+BreFLnOA8IYJP7nqmppqLsTogC9+2OH547oIqvr3Jb08+WhRVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvTO6oaI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82FFE606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 05:12:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WvTO6oaI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E60DF1F000DA;
	Thu, 24 Dec 2026 05:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798089152;
	bh=u4Jm1MH5NjUZwqRgkY9jzlbMCR+arkg9tP13a173Crw=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=WvTO6oaInRJEUjahfWF+zS0hPDRFRp5RGKcLczkmJZmhUCgz5mmT3NDchQEpYnecH
	 8vXvknwQ3MkhjnaeLfmPtQe+qb4+z4dPtbgvnbajDqOfo53ATfL2KVfFkFEb8C7mHZ
	 lhF6Wdn9VULnhuoXPBhXQk7+2dYSRDwa7nc7NSOpi9xU/lwevqTqBkILAfh4GDKxtH
	 hiprsZ5abDBus4/ddUb7n6WqLoGWSGZyFHbU1rdeUck4ChU6D5IVB4kAVAcrhDAoOP
	 FTf8EGeVXbvPCCm2XReu0mmUbmDZZWZAxUIyAqEZByrn3amegrtgq0ifkkEtsCm9ia
	 ybdHFJY3acxSQ==
Subject:
 Re: [PATCH mptcp-net 03/13] mptcp: reset MP_JOIN subflows on simult connect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, quanyeyang@proton.me, cuitao@kylinos.cn,
 kuba@kernel.org
Date: Thu, 24 Dec 2026 05:12:31 +0000
Message-ID: <179808915148.3131.197500961531212074@kernel.org>
In-Reply-To: <20261222-mptcp-cmason-fixes-extract1-v1-3-1869f51c504b@kernel.org>
References: <20261222-mptcp-cmason-fixes-extract1-v1-3-1869f51c504b@kernel.org>
X-sashiko-severity: Medium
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

Thank you for your contribution! Sashiko AI review found 2 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 1 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: TCP_SYN_RECV->TCP_FIN_WAIT1 bypasses MP_JOIN simult-
  connect reset
- [Low] The new simultaneous-connect reset in subflow_state_change()
  (net/mptcp/subflow.c:1997-2002) increments…

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but resetting the
  MP_JOIN subflow in subflow_state_change()…

--

mptcp: reset MP_JOIN subflows on simult connect

This commit resets active MP_JOIN subflows that reach the established state
through a simultaneous connect, because the peer's HMAC was never checked in
that case. It also makes check_fully_established() ignore MPTCP options
received on such subflows before the MP_JOIN handshake is done, to avoid a
warning in subflow_data_ready() and an unexpected fallback to TCP.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 1f95dc268d11b..9322e6278a93d 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1993,6 +1993,15 @@ static void subflow_state_change(struct sock *sk)
>  
>  	__subflow_state_change(sk);
>  
> +	/* simult connect: the peer's HMAC was never checked */
> +	if (unlikely(subflow->request_join && !subflow->mp_join &&
> +		     sk->sk_state == TCP_ESTABLISHED)) {
> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);

[Severity: Medium]
Can a subflow skip this check by leaving TCP_SYN_RECV without ever
entering TCP_ESTABLISHED?

On a crossed SYN, tcp_rcv_synsent_state_process() moves the subflow to
TCP_SYN_RECV without calling sk->sk_state_change(). If the subflow is
closed locally at that point, e.g. after a RM_ADDR, a subflow destroy
from the userspace PM, or a close of the MPTCP socket, it goes directly
to TCP_FIN_WAIT1:

__mptcp_close_ssk()
  __tcp_close()
    tcp_close_state()       <- TCP_SYN_RECV to TCP_FIN_WAIT1
    tcp_send_fin()

The reset added here is then never reached. If the peer next sends an
ACK with a FIN and no data, tcp_rcv_state_process() doesn't stop at the
RCV_SHUTDOWN check, and calls tcp_data_queue():

tcp_data_queue()
  mptcp_incoming_options()
    check_fully_established()   <- new early return false, no reset
    return sk->sk_state != TCP_CLOSE;   <- true, packet accepted
  tcp_try_rmem_schedule()       <- can fail under memory pressure
  sk->sk_data_ready()
    subflow_data_ready()
      WARN_ON_ONCE(...)

So the FIN is processed on a subflow where the peer's HMAC was never
checked. If tcp_try_rmem_schedule() also fails, the subflow has neither
mp_capable nor mp_join set, and it is not in TCP_CLOSE. Without a
previous fallback, that looks like the same warning in
subflow_data_ready() as the one this patch wants to prevent. It needs a
local close in a small window plus memory pressure, but the rest is
controlled by the peer, or by an attacker on the path of this subflow.

The early return added in check_fully_established() seems to be part of
the problem: mptcp_incoming_options() takes a false return with a state
other than TCP_CLOSE as a fallback to plain TCP, and lets the packet
through.

Would it be better to also reset the subflow in
check_fully_established() when it is past TCP_SYN_SENT, or to catch this
earlier, e.g. by checking subflow_simultaneous_connect() for
request_join in mptcp_syn_options(), as already done there for
request_mptcp?

[Severity: Low]
This isn't a functional bug, but could the comments describing this counter
be updated to cover the simultaneous connect case?

In net/mptcp/mib.h, it is documented as:

	MPTCP_MIB_MPJOINSYNACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in SYN/ACK */

and it is exported as MPJoinSynAckNoMPJoin in net/mptcp/mib.c.

With this new increment in subflow_state_change(), the counter also goes up
when the MP_JOIN SYN is answered by a bare SYN and then a plain ACK, so
without any SYN/ACK being received. It could also go up if a non-standard
peer follows its crossed SYN with a SYN/ACK carrying a valid MP_JOIN option,
as that option is not parsed on this path.

The choice of counter looks deliberate from the commit message, and
subflow_finish_connect() could already increment it on the next packet after
a simultaneous connect.

Would it make sense to mention this case in mib.h, and in the comment in
chk_join_nr() in mptcp_join.sh, which only describes the client receiving
the SYN/ACK?

> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;

[Severity: Low]
This is a pre-existing issue, not introduced by this patch, but can the
packet that triggers this reset still cause a spurious SIGURG for the
application?

The return here only leaves the state change callback. In
net/ipv4/tcp_input.c, tcp_rcv_state_process() then continues with the same
packet:

	tcp_set_state(sk, TCP_ESTABLISHED);
	sk->sk_state_change(sk);
	...
	/* step 6: check the URG bit */
	tcp_urg(sk, skb, th);

If the ACK completing the simultaneous connect has the URG flag set with a
new valid urgent pointer, this looks possible:

tcp_rcv_state_process()
  subflow_state_change()
    mptcp_subflow_reset()
      tcp_done()              <- subflow is now in TCP_CLOSE
  tcp_urg()
    tcp_check_urg()
      sk_send_sigurg()        <- no check on the socket state

__mptcp_subflow_connect() has grafted the subflow onto the socket of the
parent MPTCP connection, and tcp_done() doesn't detach it. If the application
has set an owner on the MPTCP socket, e.g. with F_SETOWN, would it then get a
SIGURG for a subflow that has just been rejected?

The same tcp_urg() call was already reached before this patch. The existing
reset for a SYN/ACK without MP_JOIN behaves the same way, as
tcp_rcv_state_process() also calls tcp_urg() after
tcp_rcv_synsent_state_process() returns.

> +	}
> +
>  	/* Rx queue processing is unneeded, error reporting will take place at
>  	 * __mptcp_close_ssk() time and subflow reset can't happen in case of
>  	 * fallback: subflow_sched_work_if_closed() would be a no-op.

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-cmason-fixes-extract1-v1-0-1869f51c504b%40kernel.org
