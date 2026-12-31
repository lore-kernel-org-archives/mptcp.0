Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798696988;
	b=SKaciHDbz8Z4JhVbF2yE2//1y/fMODmfR4UQTN3Fe1uwWOFUsT9VVVItQrdfiMmg8T5V
	 l5PqzJr8Lo0SWXF6M8MIQAFroGWpM1wD8pWoYtzTrfCIue5tpekTsS8MnCiof8JkYls1N
	 Tq4TeBcx7mSfZdEgeMSKqj6AaLOKRsLhmTtfAgRWkYhvrULCO3bsvaoRj4XMUGaeuUZQO
	 YQQ7A56Rk715BC3tzfOvnnVT4wCwaMq3HFrc88HcwhHIJnzyKVH1gL88hByLVHLVSgOzC
	 ci5wJy4tQM38wXNTEJ5MNi5gOPlG9eLzAFBGPz34ANLHkjex1aOYzKtEjRr6qO3H0Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798696988;
	h=Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version;
	bh=GHRNv2jGydAnDP6T54ZhZPbkIcF1LQHl1+T3AQCJS2Y=;
	b=lK03mUWtPu7joG/JnOJIWI6hRMha+T4fyAhcXSO9dvOj1Cm+XZ614E1LEyT2y0JjGRTQ
	 AK7420EycLTNd2LD3xWfQHeaW/DJNKv7SmUcuqJzQrj3YOTzRp76RBpjvTvDmoa+GdZXk
	 Gg7/vEejp4qGYUjh+OxC7FdoAaHaVZuXELZmBRLJj780EOHNY2jmnr60GEuhlgLhjj8Z9
	 B3sYvfXBfL4LgTvRbUlpi7jyQJ3ruemOYb8J8NI+umn0X99ejuzb4MiAP4J1vGXJw5pG9
	 5U9pwcHNBD8pyTd5wZgcSWFH3QOqC4S+AfdZORdT+/JMjwcZbat2YdBHRWaCIT+3zVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecLSadoY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50743606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 06:03:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ecLSadoY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CD0CB1F000DA;
	Thu, 31 Dec 2026 06:03:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798696988;
	bh=GHRNv2jGydAnDP6T54ZhZPbkIcF1LQHl1+T3AQCJS2Y=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=ecLSadoYXKHDkD/mblJjgbMA1fIKnXuJTaPX5lPEq6QGx+aZooCXP0f9z0Xztf4Lk
	 QjUU4liepQQz23wBJ2juv8dOmS5Llvkj2TzlTY61+I0rRLN4F04e52bj6f964CM3iA
	 XsaZMsum7lXW5U/MS4F+3fDMfaRpkwkP078u0eF1oug5fearsiEAdSXpELsKiqEvFk
	 lMc0Jt52hfWldnN1/67wkS0zbhQneha/zpLv2Po3LDF/lsD9PXYBXykzCiwe17JN37
	 2QBIitkt7S63SToPZyB9Ar0gGbxR1B30TTXXXfQRL9TuBNUWRIl2okDqxmaaQjKRvK
	 k+LwfsxZT7MtA==
Subject: Re: [PATCH mptcp-net v10 04/19] selftests: mptcp: join: new ID0
 subflow from the right IP
From: netdev-bot+sashiko@kernel.org
To: matttbe@kernel.org
Cc: mptcp@lists.linux.dev, geliang@kernel.org, kuba@kernel.org
Date: Thu, 31 Dec 2026 06:03:07 +0000
Message-ID: <179869698740.3131.13752622232223212790@kernel.org>
In-Reply-To: <20261229-mptcp-pm-userspace-id0-case-v10-4-446ff86ebfbd@kernel.org>
References: <20261229-mptcp-pm-userspace-id0-case-v10-4-446ff86ebfbd@kernel.org>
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
  (tools/testing/selftests/net/mptcp/mptcp_join.sh:4226), the "dump…

--

selftests: mptcp: join: new ID0 subflow from the right IP

This commit changes the userspace PM "id 0 subflow" selftest to create the
subflow from the initial IP address, and checks that using a different IP
address with ID 0 is rejected. It also adapts the expected address dump, which
is now empty because the initial ID0 address is no longer dumped.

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

[Severity: Low]
Can this check in userspace_tests() still tell an empty dump apart from a
failed one at this point in the series?

If mptcp_userspace_pm_dump_addr() in net/mptcp/pm_userspace.c returns -EINVAL,
for example because the token is not found or the userspace PM is not selected,
netlink_dump_done() puts that error in the NLMSG_DONE payload.

do_nl_req() in pm_nl_ctl.c then stops without reading it:

	if (nh->nlmsg_type == NLMSG_DONE)
		break;

print_addrs() does the same, and dump_addrs() returns 0 with nothing printed.

mptcp_lib_check_output() in mptcp_lib.sh would then see a zero exit code and
an empty output matching the new expected value:

	elif [ "${out}" = "${expected}" ]; then
		return 0

Would the "id 0 subflow" dump check then report success, as if the ID0 entry
had been filtered out?

This appears to be resolved later in the series by the commit "selftests:
mptcp: pm_nl_ctl: report dump errors", and the notes under the patch mention
that dump errors are only reported since a following patch. The question only
applies to trees that have this commit without that one, such as -net.

>  		chk_join_nr 1 1 1
>  		chk_mptcp_info subflows 1 subflows 1
>  		chk_subflows_total 2 2

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261229-mptcp-pm-userspace-id0-case-v10-0-446ff86ebfbd%40kernel.org
