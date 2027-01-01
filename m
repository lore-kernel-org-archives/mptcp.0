Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802251;
	b=Uq0ySD07K+xW/5t25F9YfIKVnCgNyMOksnW8sGJHfHNFCeuKga7CdP4H1YbzjOT8oEBt
	 YzmD2FkImvzfQqkfBUE7x8iJpkznTjHFHfltH45piqIcdW5SAuaGe0JRDorLuxErYm7m2
	 EVg+vs66UX8bgHbfU4h1Xj3lajv9ML9Z70S45owpNxAtsu4rS1DsUJBb4PJXy9w5+6CXV
	 2euDNAAlACitE/Z0cW46kqu6q5Jl8uJ2pHLfeo1PsrgS03DG7MYh8zgd7D9SFTgOw59dl
	 K6hjkbamYdVtWfLWVUsltKT+KozGRkjVblADucg3WWcx+jyUgl1XQV5ub6bDrVLcmHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802251;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=YRiFsjIzJdRiVlg0LZh3pgTooqMzz2ZMOIg2vdO1rnc=;
	b=cmKR6CrMPFdn1aZELEFEX7NnNYlLQnAVYJLmjVKg8vpUxOzr65sivMMzdtkMoRaMd5tU
	 ZadyEOV4FzoDnGDtvrCeea66yCUdQx6NTsh7XEU+T4eJzcha8yxxvwgScQOzYCvVr918/
	 gpPvNZpe/oKavk0ODz1HN8KViiK7MQU91tiTFphf/GY8WOktkhHiqOSKLse4MVeDoVxyO
	 mSaMs3xGX1FKr4BXP1uhBm3hvkZkkR4vB9Tkk3PWcatpIAhArTu2wSMGiwjoaqzCLrkd0
	 FadAYVf0K6mQ4ihedX4ePu5Ivna+P7KCpXaWfvnxtFuA2ukwqVnYR8zB3g/t8Rjofbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7RMZqFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27666606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=b7RMZqFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7AC01F000D3;
	Fri,  1 Jan 2027 11:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802251;
	bh=YRiFsjIzJdRiVlg0LZh3pgTooqMzz2ZMOIg2vdO1rnc=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=b7RMZqFh0G1v3eX9qeDbINhJfovFUPZdfxLg0xO43+sgXQIyDvAosTQKS+NYe2qGY
	 ljAteMZ+npuMH/wwLEuPebT3VnxikM8Jcc8N+eqRVZERsVlNRY1flAbeo9Qx9ksNNL
	 vdTGbkiIV1t++6Sh0t6dmL8Qukd7D+2W+ygxN7hXkg/C+qF8Sq9WK8a/lx6cr+4U9V
	 oUVgIHx7mND9UU7y9jZAAfjcq6RNg9ZBIDN8Brv6O8tJqQA2ZkV80sqtI0aKmdEuqm
	 vMe/4XeDgMuOx/inyF356SBasZu6HJT8wYEqU1OmjoNsd1C93E6qWDwkL3QCbFLlan
	 JGflg4xWXDyQQ==
Subject: Re: [PATCH mptcp-next mptcp-net v11 10/21] mptcp: check the port the
 MP_JOIN was sent to
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:30 +0000
Message-ID: <179880225041.3131.6773453938534154551@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-10-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-10-22f201fcdea3@kernel.org>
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

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0 (1)

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] mptcp: MP_JOIN to port 0 under TPROXY matches port-less
  ADD_ADDR entries

Pre-existing issues:
- [Low] This problem wasn't introduced by this patch, but the in-tree
  MPTCP selftests that exercise the MP_JOIN port check cannot tell the…

--

mptcp: check the port the MP_JOIN was sent to

This commit changes the MP_JOIN port check to use the address and port the
MP_JOIN was sent to, instead of those of the listening socket. MP_JOINs were
wrongly rejected when the listener was bound to any address with the
userspace PM, or when TPROXY redirected to a listener on another port.

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index aecc758a3373d..4a76a43991ed4 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c

[ ... ]

> @@ -269,13 +269,13 @@ static int subflow_check_req(struct request_sock *req,
>  			return -EPERM;
>  		}
>  
> -		if (subflow_use_different_sport(subflow_req->msk, sk_listener)) {
> +		if (subflow_use_different_sport(subflow_req->msk, req_to_sk(req))) {

[Severity: Medium]
Can an MP_JOIN sent to TCP destination port 0 now pass this check by
matching an address that was announced without a port?

Both the in-kernel and userspace PMs store port-less ADD_ADDR entries in
msk->pm.anno_list with entry->addr.port == 0, meaning that no alternate
port was announced.

Before this patch, mptcp_pm_announced_get_id() was given the listening
socket, which always has a non-zero port, so these entries could never
match. Now the port comes from the request: ir_num is set from
tcp_hdr(skb)->dest in tcp_openreq_init(), and the peer controls that.

Port 0 can reach this code with a TPROXY rule redirecting to an explicit
port: nft_tproxy_eval_v4() looks up the listener with that port, and
doesn't reject hp->dest == 0. The TCP receive path doesn't seem to
reject it either. Then, for an MP_JOIN to an announced address:

  subflow_check_req()
    subflow_use_different_sport()    0 != msk->sk_num, true
    mptcp_pm_announced_get_id()
      mptcp_local_address()          saddr.port = 0
      mptcp_pm_announced_lookup()    matches the port-less entry

The SYN is accepted instead of being reset with MPTCP_RST_EPROHIBIT and
counted in MPTCP_MIB_MISMATCHPORTSYNRX. The check on the 3rd ACK in
subflow_syn_recv_sock() doesn't catch it either: child->sk_num is also
0, so the same entry is found and the subflow is established on a port
that was never announced.

The impact is limited, as the peer still needs a valid token and HMAC
for an existing connection, but this is a case the port check is
supposed to reject, and it did before this patch.

Should mptcp_pm_announced_get_id() return -1 when saddr.port is 0, or
would it be better to reject port 0 in the two callers here?

[Severity: Low]
This isn't a bug introduced by this patch, but could the MPTCP selftests be
extended to cover this check in subflow_check_req(), and the matching one in
subflow_syn_recv_sock()?

The old and new checks only differ when the address or port of the listener
is not the destination of the MP_JOIN. The existing tests don't seem to
create that situation.

In tools/testing/selftests/net/mptcp/userspace_pm.sh, test_subflows() binds
the new-port listeners to the exact announced address, never to 0.0.0.0
or :::

	ip netns exec "$ns2" ./pm_nl_ctl listen 10.0.2.2\
	   $new4_port &
	...
	ip netns exec "$ns1" ./pm_nl_ctl listen 10.0.2.1\
	   $new4_port &

In tools/testing/selftests/net/mptcp/mptcp_connect.sh, the TPROXY rule in
run_test_transparent() keeps the original destination port:

	tcp dport 20000 tproxy to :20000 meta mark set 1 accept

There also doesn't seem to be a test expecting a rejection. In
tools/testing/selftests/net/mptcp/mptcp_join.sh, chk_add_nr() compares
MPTcpExtMismatchPortSynRx and MPTcpExtMismatchPortAckRx with values that are
never reassigned:

	local mis_syn_nr=0
	local mis_ack_nr=0

If the code went back to using the listening socket, or accepted an MP_JOIN
to an unannounced port, would any of these tests catch it?

>  			int local_id;
>  
>  			pr_debug("syn inet_sport=%d %d\n",

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
