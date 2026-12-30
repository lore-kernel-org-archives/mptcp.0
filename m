Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675153;
	b=5RmjTIIR9+h0EID5KA2Yqh4mbNJ90/QpHSaHfPQQYrxtBDP3s77bRJ+h3oebPc/5MEnq
	 zNEDPSgixpRt0cuObodt0GvOURLa/aaOYSnMaj/lHzuR6dJu3QDYDLVl/qsDbbaPBYUwH
	 yXhV/dlzUnniVvxgNGLZhk/Xi4lMRq0ojAp8rkBcWrRDQpB83QTNseJNrANNw6yCmVEfo
	 PZYnoXkNXlsr1R3UcR5NHNPgSST9qys/gwukQPwCXlQT09EawcXaOLDQRI4rhO0gOeYFu
	 UPdJu4TEHlWQ/qWvaRXTw5jC3YaNTiFo4HLhCdHFSh3xaC9QdnArfdpBt6BsZ95gXTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675153;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=aa8f6KV92MkjdMXc0N6/7Nw2kna+6EZ/4FJiVCHWxl8=;
	b=IV4qa6Uae4doP4/ofhrRjEfefV35G0P39/NNr+psHsLqOkdYEGFchFULrJbUOjeZyqcA
	 QfbaK/DTNMG1V3twx+Qjwr9UiQUp+sIk6V2slnzLMS8+kCjV+dcKqzwoJVp/6pvODI/8i
	 DaJas2F4ByD+0N0KZJZpLleX//Ruesn+oS08t3rkPndgmUj8Up+i74NoFFpB+9ANyOYEQ
	 JzCo7/4a94aaBJPbyx+M+VCcply7GBnFvgFbeUGd34A8+bSXzvgXS+TOeuJFUwHReDE9v
	 wTB7aqMqgQLczs3pIihgmpU+D2ZsFlt+1xCyjtPydnq41kfqutCdZ5wbloQ5JtTm6fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lje/Ni3Y";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAAE5606A31F;
	Wed, 30 Dec 2026 23:59:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lje/Ni3Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8909E1F000DA;
	Wed, 30 Dec 2026 23:59:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798675153;
	bh=aa8f6KV92MkjdMXc0N6/7Nw2kna+6EZ/4FJiVCHWxl8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=lje/Ni3YcyM5b28gWUWigGWU0C1c7SZhP5FGb2nBEIqNFHKoofUGad+HNLg+mkWSS
	 wpXtvP/m4DC1UM6zGAgWuCK5mfgocyIBvmPoGq5oad5t6Icg0rZz64CBBz3P+9XdWw
	 vTLKcUxSxCKFqzThDM/LVokwP2XcLOTguLOhfR/o6EKJzr21yNMCVck6UHHn0p1GJL
	 hlGts8THqNa+uvo7+Jbwzk+kHNh6zsef9oT4hAHZe0Rxv3fEozusgdgA6DAkKP9oSW
	 n9l2rDYGnVw1M2DuRJuyzg3pO6ll4e6Ep/M0Sq6cc77qXL05swZVF34xO6mI4U3Z0c
	 SG49K0fWuR3hg==
Subject: Re: [PATCH net 01/11] mptcp: reset MP_JOIN subflows on simult connect
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: martineau@kernel.org, geliang@kernel.org, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com, willemb@google.com,
 horms@kernel.org, fw@strlen.de, cuitao@kylinos.cn, netdev@vger.kernel.org,
 mptcp@lists.linux.dev, stable@vger.kernel.org
Date: Wed, 30 Dec 2026 23:59:12 +0000
Message-ID: <179867515210.2435140.17488578973868438005@kernel.org>
In-Reply-To: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-1-ab56669a26ee@kernel.org>
References: <20261230-net-mptcp-misc-fixes-7-5-rc1-v1-1-ab56669a26ee@kernel.org>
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

Unanswered issues:
- [Low] The patch increments MPTCP_MIB_MPJOINSYNACKNOMPJOIN
  ("MPJoinSynAckNoMPJoin") in two places where no SYN/ACK needs to have…

--

mptcp: reset MP_JOIN subflows on simult connect

This commit resets outgoing MP_JOIN subflows that reach the ESTABLISHED state
through a TCP simultaneous connect, because the peer's HMAC was never checked.
Subflows closed before reaching that state are reset when the next packet is
received, and MPTCP options received before the MP_JOIN handshake are ignored.

> diff --git a/net/mptcp/options.c b/net/mptcp/options.c
> index ddf62c610397a..4ac0f916e40dc 100644
> --- a/net/mptcp/options.c
> +++ b/net/mptcp/options.c
> @@ -1016,6 +1016,15 @@ static bool check_fully_established(struct mptcp_sock *msk, struct sock *ssk,
>  		goto check_notify;
>  	}
>  
> +	/* no MP_JOIN handshake: only accept resets, e.g. in reply to the SYN */
> +	if (unlikely(subflow->request_join && !subflow->mp_join)) {
> +		if (TCP_SKB_CB(skb)->tcp_flags & TCPHDR_RST)
> +			return false;
> +		MPTCP_INC_STATS(sock_net(ssk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);
> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		goto reset;
> +	}
> +

[ ... ]

> diff --git a/net/mptcp/subflow.c b/net/mptcp/subflow.c
> index 0352a7ea8960f..d9f88f73ab157 100644
> --- a/net/mptcp/subflow.c
> +++ b/net/mptcp/subflow.c
> @@ -1987,6 +1987,15 @@ static void subflow_state_change(struct sock *sk)
>  
>  	__subflow_state_change(sk);
>  
> +	/* simult connect: the peer's HMAC was never checked */
> +	if (unlikely(subflow->request_join && !subflow->mp_join &&
> +		     sk->sk_state == TCP_ESTABLISHED)) {
> +		MPTCP_INC_STATS(sock_net(sk), MPTCP_MIB_MPJOINSYNACKNOMPJOIN);

[Severity: Low]
This isn't a functional bug, but should the descriptions of
MPTCP_MIB_MPJOINSYNACKNOMPJOIN be widened now that it is also incremented
when no SYN/ACK has been received?

Before this patch, the only increment was in subflow_finish_connect(), when a
SYN/ACK arrived without the MP_JOIN option. The two new increments cover
other cases:

- subflow_state_change(), when an outgoing MP_JOIN SYN is answered with a
  bare SYN, and a following ACK moves the subflow to TCP_ESTABLISHED

- check_fully_established() in net/mptcp/options.c, on the next packet
  without RST, when the subflow was closed before reaching TCP_ESTABLISHED

The existing descriptions only mention the SYN/ACK case. In
net/mptcp/mib.h:

	MPTCP_MIB_MPJOINSYNACKNOMPJOIN,	/* MP_RST: missing MP_JOIN in SYN/ACK */

And in chk_join_nr() in tools/testing/selftests/net/mptcp/mptcp_join.sh:

	# availability.  Fixed namespaces: the *SynAck* one fires on the
	# client receiving the SYN/ACK, the others on the server.

The patch notes say these comments are still valid because "no SYN-ACK with
MP_JOIN has been processed". That premise matches the code, but the text of
the comments reads more narrowly, especially "fires on the client receiving
the SYN/ACK".

As it stands, the counter value doesn't distinguish a SYN/ACK without MP_JOIN
from a simultaneous connect that skipped the MP_JOIN handshake.

Could the two comments be updated to mention the simultaneous connect case,
or would a separate counter be preferable?

> +		subflow->reset_reason = MPTCP_RST_EMPTCP;
> +		mptcp_subflow_reset(sk);
> +		return;
> +	}

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-net-mptcp-misc-fixes-7-5-rc1-v1-0-ab56669a26ee%40kernel.org
