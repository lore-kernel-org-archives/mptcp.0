Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798485694;
	b=zKfyTQfzglQOrpC0aIr33RYqdtGRdMOS4OrBQtyWixTBIPSofr8C0UfqY2Qc6xipmQg7
	 VN+cT/e7CEGQi0FQoh/wr+ovjZKqfdcXiUqDQGCRhE9Z5X+jOifjarsz6lknwCPwsnwD5
	 07IcwMcoEpnhVBLlxJHVi9NDouOL3d5k1OEYnTC807bbFSyDNMBiJGt1HMI5uXHqFeI5K
	 4FHUHcrgODJN/sqQV9ilg+0CuMCq8S/awaB9ZhG0Z9K1Mds95kDDPZKhaYEvaVLjNlynr
	 +4pYK4+4hJOEBZnMx79XW2+IFvFMMdwW8HaRNxR4CiFHeEC1Gm2m8dQBhX1dso7bLcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798485694;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=Hd9Y3tN0doyUEgN2rrZMKjPT0vm1PG5Oh5NSfvi/M6M=;
	b=mbRD+FIImOs3ESwnExt2+zghUqI2BNrS8KBzcbhTL9E8eeIC6nkS/6zPxJ76OCt/SNOM
	 nqGb8nNeRa3tdh3TaBpku+78SWNu8nbC039isyXwrJlpv6lcIztSsx5GNOYGn9LADnLqu
	 Kk1LJb5UjVBlMXvzlvFArsafAksPoAF4mPWCBvB2j1Wlr8rs40Ip24Qtjl2i8joUc//4T
	 Zhmuhgs/ecxCGwOX05qAOSn/Y39ntnis++7RHpw5tFGAuorJ7WvKF8f193xnq6G288if2
	 JwzsKfKkYiGZ0E7TJp2cf3tDWhFt3JbOej3WYQ8FRrq2FJra3wnQGJOf/udErxIxHew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG5+1mkv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D06AA606A31F
	for <mptcp@lists.linux.dev>; Mon, 28 Dec 2026 19:21:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jG5+1mkv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 849591F000D9;
	Mon, 28 Dec 2026 19:21:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798485694;
	bh=Hd9Y3tN0doyUEgN2rrZMKjPT0vm1PG5Oh5NSfvi/M6M=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=jG5+1mkvebS6k+LRRYha8jT/Dh7phynXBjqF/yXw6ovBXNwH8DLqmub9p51yjcr/S
	 54AxF6+hjhux4ZtLhQy3lJXIpg2lkwjEdH4Ju2qemvZtp4OJAA1RjF9Rrc3GNzyvya
	 eui0Y80yhwJeGDI4e5c9j7IN3NWAjVhtHTPIr4cgdAvPA/S8I5rYoi/EZRAMiKgybT
	 QNgA9cTmOeYYmD8KsvCSK4l6bB3UQtEer+HAw5giyGTh/bP05K6FUdIULCOdbKTe4p
	 30JRUiTaR+kPXpoDTZvNEabck7IMwyLTjq14Lq2oMSWC65ZiRcQ8dc8hJpw7RBvkBl
	 XGcOnmJwt3omQ==
Message-ID: <21cfc1d6-1c22-4d80-ba49-6073798b19bc@kernel.org>
Date: Mon, 28 Dec 2026 20:21:31 +0100
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird Beta
Subject: Re: [PATCH mptcp-next] mptcp: apply cgroup sock_create settings to
 the first subflow
Content-Language: fr
To: Hungyu Lin <dennylin0707@gmail.com>
References: <20261226011200.12888-1-dennylin0707@gmail.com>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <20261226011200.12888-1-dennylin0707@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Hungyu,

On 26/12/2026 02:12, Hungyu Lin wrote:
> "ip vrf exec" attaches a BPF_CGROUP_INET_SOCK_CREATE program that binds
> each new AF_INET and AF_INET6 socket to the VRF device. Such a program
> can also set the mark and the priority. It is not run for kernel sockets,
> so with MPTCP it only changes the MPTCP socket, and not the first
> subflow, created later with sock_create_kern(). Nothing fixes this up
> afterwards, unless an option like SO_KEEPALIVE was set before: the
> options are copied only if setsockopt_seq differs, and it starts at 0 on
> both sides.

Thank you for the patch, good catch! I can reproduce the issue with
"ip vrf exec", with IPv4 and IPv6, and your patch fixes it: MPTCP then
behaves like TCP.

The code looks good to me. Sashiko reviews suggested forcing a sync of
all the options instead, but I prefer your version: a sync would also
set the congestion control of the listening sockets, and the connections
they accept would then ignore a later change of the default one.

I only have small comments. Do you mind sending a v2, please?

- This is a fix for an issue that is easy to reproduce: can you please
  use the "mptcp-net" prefix, instead of "mptcp-next"?

- Can you add in the commit message how you found this issue, and if you
  managed to reproduce it?

> A process without any privilege, started with "ip vrf exec red", can then
> use IPPROTO_MPTCP to connect to a host that is not reachable from this
> VRF. And by default, an MPTCP listener on the wildcard address started
> there accepts connections from the default VRF instead of its own. Go
> servers are affected: Go listens with MPTCP by default since version
> 1.24.

Can you also mention the errors that users are likely to see first? With
"ip vrf exec red", connect() to a host of this VRF fails, e.g. with
"Network is unreachable", and the same port cannot be used by servers in
two different VRFs: "Address already in use".

> When a subflow is created, copy the three fields that such a program can
> write directly.

Since v6.19, with commit 5ed17896a09e ("bpf: Support bpf_setsockopt()
for BPF_CGROUP_INET_SOCK_CREATE."), such a program can also set socket
options, and these are still not applied to the first subflow. This is a
different issue, no need to fix it here, but can you please mention this
limitation + it can be fixed later on? (mostly to please Sashiko)

> The device of additional subflows is still the one given
> by the path manager.

Indeed, and if it doesn't give any, these subflows are not bound to the
VRF. That's not new, and it can be handled separately: Geliang already
sent a patch for that:

https://lore.kernel.org/mptcp/4adf96455e63a35be3228434cfe2ba79ea99bcb0.1792470313.git.tanggeliang@kylinos.cn/

> Note for the backports: from v5.9 to v6.3, the first subflow is created
> before the program runs, so a different fix is needed.

Thank you for having checked that!

> Fixes: 2303f994b3e1 ("mptcp: Associate MPTCP context with TCP socket")
> Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
> ---
>  net/mptcp/subflow.c | 4 ++++
>  1 file changed, 4 insertions(+)
> 
> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960..170e5519bcc6 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1907,6 +1907,10 @@ int mptcp_subflow_create_socket(struct sock *sk, unsigned short family,
>  	/* the newly created socket has to be in the same cgroup as its parent */
>  	mptcp_attach_cgroup(sk, sf->sk);
>  
> +	sf->sk->sk_bound_dev_if = sk->sk_bound_dev_if;
> +	sf->sk->sk_priority = sk->sk_priority;
> +	sf->sk->sk_mark = sk->sk_mark;

mptcp_sockopt_sync_locked(), called a few lines below, can also copy
these fields. Can you then add a short comment here to explain why this
is needed? For example:

 /* cgroup sock_create progs set them without updating setsockopt_seq */

While at it, can you please use READ_ONCE() for sk->sk_priority?
SO_PRIORITY modifies it without holding the socket lock.

You can ignore the other comments from the AI reviews: they are about
issues that were already there before your patch. (I already have a fix
for the priority overwritten when setting the TOS.)

If you have time, a small test would be nice to avoid regressions, in a
second patch: maybe in the BPF selftests (prog_tests/mptcp.c), with a
"cgroup/sock_create" program setting the mark, and checking that the
first subflow has it. But only if it is small, and as a separate patch.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

