Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798802247;
	b=CJ+G+NxrXXtbCw5EzaRIqj2cK4jKVKn667eqLTfKQrdD+mbWgISQQLQU8bk0yAS8hk9d
	 ML4T4btFkYJnIz4cbto12GVrFgeduSOO1lMNYLrJQ8jzCkdeSi0H6CIh5K5kiXxStDkhp
	 7+uCa3TyVyATDx0wnwGfaGqdERaajCT/8tSkLz7Vo4pbDw+oUE/kJvG8sZ3HZKYRLSKk2
	 sEZeTmcTTHoxv4N+uRoCVRyfQFZcXmfB3yukqU7K9zCnblCWsAd7TXC4Kejdihq9mEYJ+
	 tXgWNm+niPbbvYloJ82Fo4gWN6HIiumIjgNRfb6eDqZwx/InRFC22IN1I9IajysKmhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798802247;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=3Q8tHQZp7FXG6vMvBzn1SETeO/hN94eG1T9+rLHOrw0=;
	b=0hQY0jyCpfttg/pGxWu2qMuuAIG+/g2D7Ep+wBNQS5QIZljriS2C3ev1Cte3Cscdlqot
	 6bWjdT4XkdnBEmHlo92cfRjGDZo42ICCwA3/Vo5uO0uOXW0n1NMPEVtm8F1zHevA8+z2d
	 9kLJTAvnABzqLTmoSezLo3LuCvQ8+cVz/7PTzlvOr47fChwjKOa3S9r8tdhP+iGlYUzWm
	 J+Kp0acYuujdl7ER9NpkrI+tIJTAN3eqY4qNEhCg/ymze1r9g7JzSipNo/IEVTUdIsTzh
	 TpllDNPzPmhBNRn8cGYjvo7aVIjLLf/BHD7+8IlL7XhTJ7Lq02rsN8/cyCig7XTgF7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jILamx1s;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29368606A31F
	for <mptcp@lists.linux.dev>; Fri,  1 Jan 2027 11:17:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jILamx1s
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9D8C1F000C4;
	Fri,  1 Jan 2027 11:17:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798802247;
	bh=3Q8tHQZp7FXG6vMvBzn1SETeO/hN94eG1T9+rLHOrw0=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=jILamx1sGMQZluHvErNn6uS49KycKB63bYO0jknbESsvwUSH+nssvA2UehVAbq7ho
	 L5JKr/R6QfLvtWM53jw1xqufRCBIn4FSVHq+vDjL1cf2BQeewnlUf6CmNwJx9alOnR
	 WFqikouqnxPCUQCaZWJsOFoipKhvl6qLMp+wDPPJkbWElpDpBkmdYJWixHc/WG3i1I
	 MH7LyjW98YkfmBMwWcLVVRw5mp9C6GLCfX9PkBNIlD0zl2jq2jWf7XOZ70b2g2W+YJ
	 Emt5FszL6UqCsFMCZoTu3bt636o7zDGlRSKsCBu+oLXYsziXXU95er99B3oiY3YifR
	 Mx8dy0N1aL78w==
Subject: Re: [PATCH mptcp-net v11 04/21] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Fri, 01 Jan 2027 11:17:26 +0000
Message-ID: <179880224642.3131.8191981807233798759@kernel.org>
In-Reply-To: <20261230-mptcp-pm-userspace-id0-case-v11-4-22f201fcdea3@kernel.org>
References: <20261230-mptcp-pm-userspace-id0-case-v11-4-22f201fcdea3@kernel.org>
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

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In userspace_tests()
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:4226), the "dump…

--

selftests: mptcp: join: new ID0 subflow from the right IP

This commit makes the userspace PM "id 0 subflow" test create the ID0 subflow
from the initial address, 10.0.1.2. It also checks that creating an ID0
subflow from another address, 10.0.3.2, is refused. The expected address dump
is now empty, because the initial ID0 address is no longer dumped.

> diff --git a/tools/testing/selftests/net/mptcp/mptcp_join.sh b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> index 8ba3b00bf1e4c..04011c6ae9888 100755
> --- a/tools/testing/selftests/net/mptcp/mptcp_join.sh
> +++ b/tools/testing/selftests/net/mptcp/mptcp_join.sh
> @@ -4214,10 +4214,16 @@ userspace_tests()

[ ... ]

> +		userspace_pm_add_sf $ns2 10.0.1.2 0
>  		wait_event ns2 MPTCP_LIB_EVENT_SUB_ESTABLISHED 1
> -		userspace_pm_chk_dump_addr "${ns2}" \
> -			"id 0 flags subflow 10.0.3.2" "id 0 subflow"
> +		userspace_pm_chk_dump_addr "${ns2}" "" "id 0 subflow"

[Severity: Medium]
Can this check in userspace_tests() still tell an empty dump from a failed
one?

If mptcp_userspace_pm_dump_addr() returns -EINVAL, for example because the
token lookup fails:

net/mptcp/pm_userspace.c:mptcp_userspace_pm_dump_addr() {
    ...
	msk = mptcp_userspace_pm_get_sock(info);
	if (!msk)
		return ret;
    ...
}

then no address is emitted, and netlink_dump_done() puts the errno in the
NLMSG_DONE payload. At this commit, do_nl_req() stops on that message without
reading the payload:

tools/testing/selftests/net/mptcp/pm_nl_ctl.c:do_nl_req() {
    ...
		if (nh->nlmsg_type == NLMSG_DONE)
			break;
    ...
}

print_addrs() also breaks on NLMSG_DONE, and dump_addrs() returns 0. The
"pm_nl_ctl dump token <token>" command then prints nothing and exits with 0,
so mptcp_lib_check_output() sees the expected empty string and the check
reports OK.

With the previous non-empty expected value, a failed dump was detected here.

This looks to be fixed later in the same series by "selftests: mptcp:
pm_nl_ctl: report dump errors", and the notes under the commit message say
that dump errors are only reported since a following patch, not for -net.

Would it make sense for trees taking this patch to also take the pm_nl_ctl
one, so that a failed dump is not reported as a success?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261230-mptcp-pm-userspace-id0-case-v11-0-22f201fcdea3%40kernel.org
