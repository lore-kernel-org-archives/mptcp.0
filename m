Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798104677;
	b=AsWMCpEid4hWIt08HViwu4ECE69aw7xUES+PwulO4fCjhPPzXwfW65ll7kZBSp4ylusM
	 rajcIsZWZrhqEOLAfASmSL91DCre0Lype2gD7oQkn4mlAZcwX87zPWX0ogxOcjETXTsWm
	 ybACkbcK3m3EsyQ6OXheAXK/mxzvt/aoLqJ4tauSuJtXjf+uLMEcag+759qwwNgWr6req
	 OKMFc/G76lfDt68+yzvE5BDJxjWhaMGXtTb2sSwzKwygF/ehBA2KPmMTGOEKYOEAM4PWM
	 A6D2l4T1zF/7RMbmzuUAxcYoYcqlRkJwKl9SPYXosQ9rpinxI1xmxVswK0J0tera9yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798104677;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=moS+y6nF1K1B1v8CKQP+tSCbHhmx3AQ53q0S64S7VAs=;
	b=rdSwRxgu7OecQdrU9MQqAXBeTRzB0AynYKawTliAHq3BM4a4ES7PLqza1HZw+hGXkjco
	 SqF3rmvw9XQO0+gLEhTF7NGLwN4Dwvf06ubHiq2iPti3rT87B82kkNgLueqvKRgLmPoXu
	 kThVzHW2b1gGyn78foDfPyD/fxOacQvB+3vV1Ky/psb02qlwpBWaNh6d+Tu4CPRoFz+QT
	 /8SsQPG2KdGYIMgzwyJg9JcaQVmkX52IHjhyUWzPbKgIeg4lcY4yM1klCOo9ajLPXBd+m
	 8DdSdDFyTtnEC3OBurKmAXEhmUn/5regUwVntiadG6dFLB43qcveYkNYdg7k5s8OS8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="XblrY/6l";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D069D606A31A
	for <mptcp@lists.linux.dev>; Thu, 24 Dec 2026 09:31:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XblrY/6l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BE3E1F008B5;
	Thu, 24 Dec 2026 09:31:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798104677;
	bh=moS+y6nF1K1B1v8CKQP+tSCbHhmx3AQ53q0S64S7VAs=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=XblrY/6lI25HOt5UtIaqOikV2NDiqxdU/5GsIn2CPLVMp96RhRZPSFwyphaHZgDj5
	 3s/DFRbqBmgfb+yFH0Wca5rFxLu4mVFgWTVR2J2gOfS/WDO0ceBBdwYdPfQWf75CeK
	 B1mu1WZInSsetPsIqICcg+klaW1qYudcZ589TAgzvsTOPoxkwvfKwM2J31tcHpiUiT
	 HakqpygEXwsg0NADRKYMFlszBFMpJeD0uawE72Iu8BVn55jdXxHXw8BV+0CkswGSeS
	 ACoHQk6ZUq4uWsRi0Rmg2X8BEvOoN8WivmqihaGbQ4YbuSQeqCbBRA6nvcI5lsbfpT
	 j4WhHoSp48tUg==
Subject: Re: [PATCH mptcp-next mptcp-net v8 15/16] selftests: mptcp: join:
 explicitly remove userspace pm addresses
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 24 Dec 2026 09:31:17 +0000
Message-ID: <179810467707.3131.1362278574321907262@kernel.org>
In-Reply-To: <20261222-mptcp-pm-userspace-id0-case-v8-15-4fe2ae8655ec@kernel.org>
References: <20261222-mptcp-pm-userspace-id0-case-v8-15-4fe2ae8655ec@kernel.org>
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

- [Low] In the 'userspace pm create destroy subflow' subtest of
  userspace_tests() (mptcp_join.sh), the new 'userspace_pm_rm_addr $ns2…

--

selftests: mptcp: join: explicitly remove userspace pm addresses

This commit updates the userspace PM subtests in mptcp_join.sh to explicitly
remove address IDs with userspace_pm_rm_addr(), now that the entries are no
longer removed when a subflow is destroyed. It adjusts the expected RM_ADDR
counters, and adds a nowait mode for the case where no RM_ADDR is sent. On
older kernels, the address is only removed if it is still there.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 375e495d0ab00..65d7fa1118857 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh

[ ... ]

> @@ -4198,9 +4216,12 @@ userspace_tests()
>  		userspace_pm_add_sf $ns2 10.0.3.2 20 224.0.0.1 2>/dev/null
>  		userspace_pm_chk_get_addr "${ns2}" "20" "id 20 flags subflow 10.0.3.2"
>  		userspace_pm_rm_sf $ns2 10.0.3.2 $MPTCP_LIB_EVENT_SUB_ESTABLISHED
> +		if userspace_pm_has_addr $ns2 20; then
> +			userspace_pm_rm_addr $ns2 20 nowait
> +		fi
>  		userspace_pm_chk_dump_addr "${ns2}" \
>  			"" \
> -			"after rm_sf 20"
> +			"after rm_addr 20"
>  		chk_rm_nr 0 1

[Severity: Low]
This isn't a kernel bug, but can the "userspace pm create destroy subflow"
subtest in userspace_tests() (mptcp_join.sh) miss an unexpected RM_ADDR here?

The nowait removal relies on this early return in net/mptcp/pm_userspace.c,
mptcp_userspace_pm_remove_addr_entry():

	if (mptcp_pm_announced_remove(msk, &entry->addr))
		anno_nr++;
	else if (!mptcp_pm_has_subflow_saddr(msk, &entry->addr))
		return;

The only check that no RM_ADDR was sent is chk_rm_nr 0 1, which reads
MPTcpExtRmAddr in the peer namespace, ns1.

That counter is updated later, from the peer's MPTCP worker:

mptcp_pm_rm_addr_received()
  mptcp_pm_schedule_work(msk, MPTCP_PM_RM_ADDR_RECEIVED)

mptcp_pm_worker()
  mptcp_pm_rm_addr_recv()
    mptcp_pm_rm_addr_or_subflow()
      __MPTCP_INC_STATS(sock_net(sk), rm_type)

With nowait, wait_rm_addr() is skipped, so nothing orders the worker before
the counter is read. If a later kernel change caused an RM_ADDR to be sent in
this case, and the peer's worker was delayed, the counter could still be 0 and
the subtest would pass.

The sender-side counter, MPTcpExtRmAddrTx in ns2, is updated when the option
is written in mptcp_established_options_rm_addr(), before the remove command
returns.

Would it make sense to add chk_rm_tx_nr 0 next to chk_rm_nr 0 1? The existing
chk_rm_tx_nr() helper already reads that counter in ns2, and the flush
subflows subtest uses the same pairing:

	chk_rm_tx_nr 0
	chk_rm_nr 0 3 simult

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261222-mptcp-pm-userspace-id0-case-v8-0-4fe2ae8655ec%40kernel.org
