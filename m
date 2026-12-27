Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798380890;
	b=IFvfmb/aYm/DKq2Y10E5zwFfK4WU5U8bMycCvE72evToxl3dk58HtJRRUdd7noW3YSS6
	 Jyn8cZqKHCJ27PE+KomkfPfxxZAVaBd4gglpqi3pp+3BvFIAIJyKQSygAwmBo29tjQGM8
	 ugA4ofE/9ccbMeyR/wmki0ej3vr4CklJK2PknVM9jzrkfsQJmOTXLZtOuWLElLGNDZkiB
	 LEjlN3fGNiNrEttvvRxVbBn+9oQxjXa1Aq3+kS5FRh1/k8aXFOlLFx4RMYBBetJBbfhzF
	 sdo8Z8VpxJW2km6D+vmX1JXjJNYIXIuWQVy9xBilmOG/R7LfGwyN2dZDbpftGVVYmCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798380890;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aKkkzN9OZ1+zqEJEyyzCRYtJZZfhDWmDepQGI7vfSBY=;
	b=0mi+x8Yvb3bmqa74XBp9sbhHlhbz9NhQMOflzIqXkJ68jP1fpy3se4u4cmXWvtMClUB9
	 tKGAEjg0blJME4Bft+bduIpZHwU0VkN/KtSI58WSozXOM+W+uWKjXOahRswkgkOtKYisH
	 XO/F9LVbSq3XH6QKhIqibvyvsZNd2dZrQHG5kJ7xpOixt/s/5UC5nJ568qPARWmOVDmoE
	 xb3cQ1s+TM+WS0fh0oFUmJWa8B/4QSrFcDWI5CmCd+0Ora719EmiIqlHa6JXchns4U1Ip
	 E6RX3wu+VJDUI32aLIezE84FRGroij/6vPoH00sfQPNTO8a+jAWRzIfmTz+TJdhLLtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1QGBTwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966CC606A31A
	for <mptcp@lists.linux.dev>; Sun, 27 Dec 2026 14:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a1QGBTwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEF1B1F000D9;
	Sun, 27 Dec 2026 14:14:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798380890;
	bh=aKkkzN9OZ1+zqEJEyyzCRYtJZZfhDWmDepQGI7vfSBY=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=a1QGBTwGLp70cefXkVlGKNfxPNfRWzlm1tdSOoNmUax37aNHjDtevt8VDE80mycoQ
	 kUT8kxJnrRHw1NRD4ib7lZFH0809h4FhjgfC71PhdBgiHRhf8VtQDfTHFoY89Rgwv4
	 DpFJp5Kg/zA/xYCYT0NaddyMRBlzQjuFoLD5ODm+MUtJlvnJypda1TmV7QuPIowoav
	 E2QdfFLlLFedmlmTucJ5mBEZqA/viYPUOTJUgIvo+HN+j6KCT2cF+SEV/AkxFGwtLr
	 SkaoM2tKKiaHqXMCssSzkPk38zzubjwuh5gcmfDmCfrztM0Wmk9oqqPV5La/5MSQqJ
	 wOMxThXBGbkFQ==
Subject: Re: [PATCH mptcp-next] mptcp: apply cgroup sock_create settings to
 the first subflow
From: netdev-bot+sashiko@kernel.org
To: dennylin0707@gmail.com
Cc: mptcp@lists.linux.dev, kuba@kernel.org
Date: Sun, 27 Dec 2026 14:14:49 +0000
Message-ID: <179838088943.3131.9466800274442746073@kernel.org>
In-Reply-To: <20261226011200.12888-1-dennylin0707@gmail.com>
References: <20261226011200.12888-1-dennylin0707@gmail.com>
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

Thank you for your contribution! Sashiko AI review found 3 potential
issue(s) to consider.

Critical: 0 · High: 0 (2) · Medium: 2 (1) · Low: 1

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] The subject says the patch applies "cgroup sock_create
  settings" to the first subflow, but mptcp_subflow_create_socket()…
- [Medium] The priority copied by mptcp_subflow_create_socket() can be
  overwritten later in the same function.
- [Low] mptcp_subflow_create_socket() reads the msk's sk_priority with a
  plain load, but this field can be written at the same time without the…

Pre-existing issues:
- [High] This problem wasn't introduced by this patch, but the VRF device
  copied in mptcp_subflow_create_socket() is discarded for every…
- [High] This problem wasn't introduced by this patch, but a
  BPF_CGROUP_INET_SOCK_CREATE program that sets SK_BPF_BYPASS_PROT_MEM…
- [Medium] This problem wasn't introduced by this patch, but passive
  MP_JOIN subflows accepted through an in-kernel PM listener (a 'signal'…

--

mptcp: apply cgroup sock_create settings to the first subflow

This commit copies sk_bound_dev_if, sk_priority and sk_mark from the MPTCP
socket to each subflow created by mptcp_subflow_create_socket(). The goal is
that settings applied by a BPF_CGROUP_INET_SOCK_CREATE program, such as the
one attached by "ip vrf exec", also take effect on the first subflow.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..170e5519bcc6f 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1907,6 +1907,10 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
>  	/* the newly created socket has to be in the same cgroup as its parent */
>  	mptcp_attach_cgroup(sk, sf->sk);
>  
> +	sf->sk->sk_bound_dev_if = sk->sk_bound_dev_if;

[Severity: High]
This is a pre-existing issue, but can a process confined with "ip vrf exec"
still get MP_JOIN subflows that are routed through the default VRF?

The device copied here is overwritten for each additional subflow created
locally, even when the path manager has no device to give:

net/mptcp/subflow.c:__mptcp_subflow_connect() {
    ...
	ssk->sk_bound_dev_if = local->ifindex;
	err = kernel_bind(sf, (struct sockaddr_unsized *)&addr, addrlen);
    ...
}

local->ifindex is always 0 when answering an ADD_ADDR with the 'any' local
address:

mptcp_pm_nl_add_addr_received()
  fill_local_addresses_vec()
    fill_local_address_any()
      memset(local, 0, sizeof(*local));
  __mptcp_subflow_connect()
    ssk->sk_bound_dev_if = 0
    kernel_connect()
      tcp_v4_connect()

The route lookup in tcp_v4_connect() is then no longer restricted to the VRF,
and the destination address and port are chosen by the remote peer.

This needs an ADD_ADDR accept limit above its default of 0. Endpoints
configured without a device ('subflow', 'fullmesh' or 'laminar') behave the
same way.

The commit message says:

    The device of additional subflows is still the one given by the path
    manager.

It does not say that no device means unbound. Could the inherited device be
kept when local->ifindex is 0, possibly only when that device is an L3 master
or is enslaved to one?

> +	sf->sk->sk_priority = sk->sk_priority;

[Severity: Medium]
Can this priority be overwritten later in the same function?

When msk->setsockopt_seq is not 0, mptcp_sockopt_sync_locked() calls
sync_socket_options(), which copies the priority before setting the TOS:

net/mptcp/sockopt.c:sync_socket_options() {
    ...
	ssk->sk_priority = sk->sk_priority;
    ...
	__ip_sock_set_tos(ssk, inet_sk(sk)->tos);
    ...
}

If the msk has a non-zero TOS, __ip_sock_set_tos() sees a TOS change on the
new subflow and replaces the priority:

net/ipv4/ip_sockglue.c:__ip_sock_set_tos() {
    ...
	if (old_tos != val) {
		WRITE_ONCE(inet_sk(sk)->tos, val);
		WRITE_ONCE(sk->sk_priority, rt_tos2priority(val));
    ...
}

For example, a sock_create program sets IP_TOS to 0x10 and then the priority
to 5, and the application sets SO_KEEPALIVE before connecting. The first
subflow then ends up with priority 6 instead of 5.

The ordering in sync_socket_options() predates this patch, but the priority
set by the cgroup program is still not applied in this case. Would it make
sense to copy sk_priority after __ip_sock_set_tos() there?

[Severity: Low]
Should this read in mptcp_subflow_create_socket() use
READ_ONCE(sk->sk_priority)?

setsockopt(SO_PRIORITY) on the MPTCP socket writes this field without the
socket lock:

mptcp_sol_socket_intval()
  sock_setsockopt()
    sk_setsockopt()
      sock_set_priority()
        WRITE_ONCE(sk->sk_priority, priority);

The msk lock held by the callers of mptcp_subflow_create_socket() does not
exclude this writer. If another thread sets SO_PRIORITY during connect(),
bind() or listen(), or while the PM worker creates a subflow, KCSAN can report
a data race on this plain load.

There is no lasting functional effect, because mptcp_sol_socket_sync_intval()
later writes the new priority to every subflow in conn_list.

> +	sf->sk->sk_mark = sk->sk_mark;

[Severity: Medium]
Are settings made by the sock_create program with bpf_setsockopt() still lost
on the first subflow?

The subject says "apply cgroup sock_create settings to the first subflow", but
only these three fields are copied. A BPF_CGROUP_INET_SOCK_CREATE program can
also call bpf_setsockopt() to change these options on the MPTCP socket:

  SO_KEEPALIVE, SO_RCVBUF, SO_SNDBUF, SO_REUSEADDR, SO_REUSEPORT,
  IP_TOS, IP_TRANSPARENT, IPV6_TCLASS

The helper returns success, but bpf_sock_create_setsockopt() goes through
__bpf_setsockopt() and never updates msk->setsockopt_seq. Both sequence
numbers are then still 0 here, and the sync is skipped:

net/mptcp/sockopt.c:mptcp_sockopt_sync_locked() {
    ...
	if (READ_ONCE(subflow->setsockopt_seq) != msk->setsockopt_seq) {
		sync_socket_options(msk, ssk);
    ...
}

As an example, bpf_setsockopt(IP_TOS, 0x10) sets both the TOS and the derived
priority on the msk. The new code copies the priority, but not the TOS.

The commit message mentions the fields that a program "can write directly",
without saying that the other settings are not propagated. Could they be
propagated too, or could this limitation be stated in the subject and message?

Forcing sync_socket_options() for the first subflow would cover most of them,
but not sk_reuse and sk_reuseport, which it does not copy.

[Severity: High]
This is a pre-existing issue, but should sk_bypass_prot_mem be copied next to
these three fields in mptcp_subflow_create_socket()?

A BPF_CGROUP_INET_SOCK_CREATE program can set SK_BPF_BYPASS_PROT_MEM on an
MPTCP socket. sk_bpf_set_get_bypass_prot_mem() then sets the flag on the msk
only, and sync_socket_options() does not copy it either.

On receive, the subflow does not have the flag, so its memory is added to the
global tcp_memory_allocated counter:

net/core/sock.c:__sk_mem_raise_allocated_reason() {
    ...
	if (!sk->sk_bypass_prot_mem) {
		sk_memory_allocated_add(sk, amt);
    ...
}

mptcp_borrow_fwdmem() then moves this forward memory to the msk, which does
have the flag. When the msk reclaims it, the counter is not decremented:

net/core/sock.c:__sk_mem_reduce_allocated() {
    ...
	if (sk->sk_bypass_prot_mem)
		return;

	sk_memory_allocated_sub(sk, amount);
    ...
}

Does the global TCP memory counter then grow with the MPTCP data received,
without being corrected when the sockets are closed? mptcp_prot and TCP share
this counter, so unrelated TCP sockets would eventually see memory pressure
and then the tcp_mem hard limit.

Accepted connections look affected too, because the msk and the subflow are
cloned from a listener pair with the same mismatch.

[Severity: Medium]
This isn't a bug introduced by this patch, but do passive MP_JOIN subflows
accepted through an in-kernel PM listener miss the mark set by the cgroup
program?

With a 'signal' endpoint with a port, mptcp_pm_nl_create_listen_socket()
creates the listener with sock_create_kern(). The program is not run for it,
so its mark stays 0.

A subflow joining through this port is cloned from that listener, and does not
go through mptcp_subflow_create_socket() for this msk. In
subflow_syn_recv_sock(), it also takes the listener's sequence number:

	ctx->setsockopt_seq = listener->setsockopt_seq;

If the application did not set any option that increments
msk->setsockopt_seq, both values are 0. The mptcp_sockopt_sync_locked() call
in __mptcp_finish_join() then skips the copy, and the joined subflow sends its
traffic without the fwmark used by the first subflow.

The priority does not have this problem, because sk_clone() resets it to 0 on
accepted sockets.

> +
>  	/* kernel sockets do not by default acquire net ref, but TCP timer
>  	 * needs it.

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261226011200.12888-1-dennylin0707%40gmail.com
