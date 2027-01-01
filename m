Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802253;
	b=WSNrBUaeE/tg/FqF0pgXbHH3ybV34Cltp0onepInDm5a75IGBkEaAS9rA+O1aY5xSCsT
	 Vjub+P2DNAyPOZZ20Sx5Orjs9alFqsrEyFMLjs4sAyB3wwWdWzYY+HM6RFnvvC6soNXLd
	 Xbptx3nwIay2Jmgkn7joDShXii+1pUfZm1dgLbVwcLUhlADVeSa5DHviPG+jCyskdmFgI
	 G2sk9utVZ5YDJaX6MA0Y6a/9Q102r6R+Tmmju3qLZBLddJWzbL6lO1Cv0VUIQkN7KRWoa
	 GCDxzl1Hie6KVirig422I1MEIsl31MAX2JhZ+lbsQNKL38kEEvKsWopT5fI+hzjlP8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802253;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=/AdVq9qJjqiWwhT7cl16vSmCMhwyvv05MhMNnxLbbYk=;
	b=SoAfMbM3D5kK9FEn2H8RCrOYvV3lODzqduZ/GPbgwehlBAk0qCmEzByNCp4xS5dJ9pF3
	 Qx9dK4dWi0ZK0/lm6Zttz0KRONuA6kcUGW3N5DYDiz1FOG6HxPHOLs5oJmRm4auFtBbD1
	 JP8SPTdM0Ijds2OWUMiahfr/bfYQTDTXXf5oemHVAYW8CpE3MGaRkM2wNhS/14nroGq5w
	 qXcxo3qGSjNYQIXHQh1XpkKuNn/TWM2AVN4HbyRnRttPKf7N1Vm0NOtWBVhM40B8qkpyg
	 VeSQJqd9YPV5zKT6D3gImO9zEmTTOW+gY0p4LuQhDwRUA2G5RmAgn0xytQU/rXETKcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmGIMgLb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C181606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmGIMgLb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A0B1F000E1;
	Fri,  1 Jan 2027 11:17:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802252;
	bh=/AdVq9qJjqiWwhT7cl16vSmCMhwyvv05MhMNnxLbbYk=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=mmGIMgLb9CZ50xWLDqT65iOfe18AehOnx5MkIfj17AbX6zlzPZD3xE4a8/BkEyE7n
	 VkFEthTJdiDYqFd1kaUKfb0/gOGZQs7zCaRH/kWShIAhhxQDeYvAGSxLQUrAALGTTZ
	 IqvEQ+NW5pMwPVz2gTAp49Cn4iv9QfAdF0fRIcBJZzsrY4AztUDCwXw5d6HFpGuz2C
	 WSPq5ietOTNcic6r2udY0aVXyuRelDNBxx3YILJWYb+LdCP31oWzjeX/W5Hmfap8nY
	 aqh/1GJq0wBuxwysIutYLUdypAXND7squ2LA5oWz6oGw08EVSo6n1mkfN3hV3FXmYA
	 WUSsyrR40WNJQ==
Subject: Re: [PATCH mptcp-next mptcp-net v11 12/21] selftests: mptcp: join:
 fix userspace_pm_rm_addr helper
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:31 +0000
Message-ID: <179880225194.3131.3029268596570162563@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-12-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-12-22f201fcdea3@kernel.org>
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

- [Low] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh), subtest 'userspace…

--

selftests: mptcp: join: fix userspace_pm_rm_addr helper

This commit makes userspace_pm_rm_addr() check the RmAddr counter on the
receiver side instead of the sender side, so that it no longer waits for the
whole timeout. It also adds explicit waits for the SUB_CLOSED event in the
userspace PM subtests that remove an address or destroy a subflow, before
their counters are checked.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 04011c6ae9888..605991b908f6d 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4189,6 +4195,7 @@ userspace_tests()
>  			"subflow"
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 1

[Severity: Low]
Can this wait in userspace_tests() return before ns1 has updated the counter
that is checked next?

The notes below the commit message already mention that the event is sent just
before the counters are decremented, and that a race is only theoretical. It
does look very unlikely, and this is still better than having no wait for ns1
here.

In net/mptcp/protocol.c, the event is sent first:

mptcp_close_ssk() {
	...
	if (sk->sk_state == TCP_ESTABLISHED)
		mptcp_event(MPTCP_EVENT_SUB_CLOSED, msk, ssk, GFP_KERNEL);
	...
	mptcp_pm_subflow_check_next(msk, subflow);
	...
}

and extra_subflows is only decremented afterwards, in
mptcp_pm_subflow_check_next()->__mptcp_pm_close_subflow().

The msk socket lock held by the worker doesn't seem to order the reader, as
the counter is read before taking that lock in net/mptcp/sockopt.c:

mptcp_diag_fill_info() {
	...
	info->mptcpi_extra_subflows = READ_ONCE(msk->pm.extra_subflows);
	...
	slow = lock_sock_fast(sk);
	...
}

In the "userspace pm create destroy subflow" subtest, the commands between
this wait and the first counter check either act on ns2 or only read MIB
counters:

	userspace_pm_chk_dump_addr "${ns2}" ...
	chk_rm_nr 0 1
	chk_mptcp_info subflows 0 subflows 0

If the ns1 worker is stalled between the event and the decrement until
chk_mptcp_info runs, could ss report subflows=1 for ns1, and the subtest fail
spuriously?

The "userspace pm add & remove address" subtest has the same ordering after
its wait_event ns1 MPTCP_LIB_EVENT_SUB_CLOSED 2. There, the ns1 address dump
that follows takes the msk lock and waits for the worker, so it only looks
exposed when that dump is skipped because the mptcp_userspace_pm_dump_addr
symbol is missing.

Would polling the expected subflow counter with a bounded retry, instead of
relying on the event, close this window?

>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
>  			"after rm_sf 20"

[ ... ]

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
