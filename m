Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796296221;
	b=biUGivn5p0x8NhIvJ9206kQwJaTYwPOUrL/j91J3Dvjn2uEM2AGuWDEQXPkN+6t/OYlN
	 R5BoPo9hCc/3IV7lALgQbYjeMgmlElxWMKdHvR9f7+xvtTmDv2HlM5GhiBn8AeotBsM41
	 t3IlAKweBxSZVQHjQZjtn8wfaZibvyImQ7AtPlZn05bbv+XwPC1nbMdgQEaviop7HSAj1
	 JEeVdDMTNaM/3crHwYEFRFCXMf4sa27DuzU07e8CGdDps7HlEJfv+I62+1r+JAi7N+LGL
	 1FEzPvwLsj97yqIurdOPPeQTHeVgb6O/XJkMDDvvhd5n+gbZx5e2cYzZJjAIKf4sGRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796296221;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:References:From:Cc:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=LiYNpPxFJFAWIIUoTGym806nDhR6m0mFZOJUsTWU0R0=;
	b=qCZ7VSmVO9lwEUxmfiWPeA5muyryHLWsJG4o4i16JLBTEIP1fpmKR7AAQNwVvpAexjTP
	 vmm/Jl8kNb+flr3rgNvp0a9RL2NnOZ7750tGR4rwd7JJDdFL5m5QKgRyif1nidj7yUg5d
	 U72DUEkgk3DD5wPo7w1AM1oYRe6/ghfROj/WqO7U1mia3BGuIMhpj8eSrnshyruiK01u3
	 LBhZJ9b7+q0JkL1QFeGEKj+D6j7t/Eoy5Ks7HoORpuQ61K2IPBqJ9XSWxqLCTYega+wz/
	 +chyAT5MG3PUJXBDKY8cJcJlJk+//cHtXeZfRvbP6ogso4Ezf21WFd8lnOIy1U9kLpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxTUgGa5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081C3606A32C
	for <mptcp@lists.linux.dev>; Thu,  3 Dec 2026 11:10:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NxTUgGa5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F0C5D1F00893;
	Thu,  3 Dec 2026 11:10:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796296220;
	bh=LiYNpPxFJFAWIIUoTGym806nDhR6m0mFZOJUsTWU0R0=;
	h=Date:Subject:To:References:From:Cc:In-Reply-To;
	b=NxTUgGa5hkhwsA+LZ58FmxxNYo2tzWVNeQG38cuy0QMcL2suVATAIy00pw7xCbQ1o
	 wy1GSGScV5+XdN6kI0gIpcDTqGOG7+IvWxGjuyKnDXZ/2m16h5ScT0bVDmBWJsbgjz
	 W/fNpQW1wridvIJa7xtygB7pwcCT+hPR0PG+LgPJlKAvqIZkQ3fWfus0ilENEsqsTq
	 5Wuw/TshKSZzcFCSYcQVRPWV9XwBWw7skjW82cmJyGcRtKx8FUjgm3xJkm8PH05cDL
	 MW585WDkypik8eEVb3Ppjt2gwCR0Bk8FDImuiQ/lxJ+SbiwmTh+Br1TDYLEj4l2ObZ
	 rsXLCCRhJhIpw==
Message-ID: <3d485900-7da0-458b-8343-5b02bca01ef3@kernel.org>
Date: Thu, 3 Dec 2026 12:10:17 +0100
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
Subject: Re: [PATCH mptcp-net v6 4/5] mptcp: fix TFO SIOCINQ overflow in
 mptcp_inq_hint
Content-Language: fr
To: Geliang Tang <geliang@kernel.org>
References: <cover.1796101973.git.tanggeliang@kylinos.cn>
 <9cb018944482b1625b02935a0bdc042cf8328501.1796101973.git.tanggeliang@kylinos.cn>
From: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <9cb018944482b1625b02935a0bdc042cf8328501.1796101973.git.tanggeliang@kylinos.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi Geliang,

On 01/12/2026 06:20, Geliang Tang wrote:
> From: Geliang Tang <tanggeliang@kylinos.cn>
> 
> On passive TFO the head skb's map_seq is -skb->len, so mptcp_inq_hint()
> computing "ack_seq - map_seq" yields iasn + len, usually >= INT_MAX, and
> SIOCINQ/FIONREAD/TCP_CM_INQ report INT_MAX. This also breaks receive
> buffer autotuning via mptcp_rcv_space_adjust().
> 
> Use mptcp_data_avail() (bytes_received - bytes_consumed) instead. Add the
> FIN byte (+1) when SOCK_DONE is set, or when not in fallback and
> mptcp_data_fin() reports ack_seq caught up; the fallback path is excluded
> since subflow_sched_work_if_closed() sets rcv_data_fin on any subflow
> close (including RST), which would count a spurious FIN byte.

Thank you for this series!

I would like to include this patch for -net, and the rest for -next, but
I see it also depends on the two previous patches. Let me check if we
couldn't have a shorter fix (replacing the head-skb computation with
mptcp_data_avail()?) to fix this specific TFO case wouldn't be better.
I'm going to check that today, and get back to you.

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

