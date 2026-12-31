Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798719906;
	b=oqqkoSvKJOnF08G+2knhz8OHul4NJXjvNSrBAdDucZ+f2Uiet4MR7CXZ9vX39HQSaMuE
	 iRRcFJNOKrzPLfk5cTG36eE/Y/Gr81Cy+XVEJEFKNnUPkmeORWClRJ+RCy8KMyHWxy0ca
	 riJeAoZRIE8Ibn1oq2g0/+jB9pAgGMmF8u2NJwYlKdzY2s7wtb6jC8/UUtLgYY/Sfu8YJ
	 L38WBo2uTgcBjdoQobY7YLoFlhwOjr2+cYrIpchhRGI00+NB9JHhBmvZNeKbNlp3/TLhn
	 FngxrBXQh8was6Q0C1TetCvSaEEyhPUdXtW2QxF/OMNbiNdON2uNywwzxG77IdhHI+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798719906;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:From:To:Cc:References:Autocrypt:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=4nS/pyv3vAPjBGJcs7U/nvgcF5rrisKFhIT2Pka2VI0=;
	b=ke0MCcrW+kTq1lIz1QHTGkWh/oK2ESHOr4X5KAHQAfbZa5QVvST6+nFu2UFi3VWFEHQg
	 q3ZH9balF7xlA9lvFDPLXOevsEMH3ZXi3z/vhT5vY02WzPGkfdQc9rj+Io5SunmVFgSFK
	 7jQ7pNnHTL9hqqnBkOhEMq9UauZFg8W6ATkm1DT2qvlqi08S59xx4BzwSqXoBgJ8T91OJ
	 ZYehBnnPpSg7rgx5CZ7Roo5rI9bKtMrJ/ZJ8niBlxov5FFymTaBCHp59UFhwaFQ/tcuQg
	 H3h2erE4+SDUJ/waDpqZUalwj2Ax9qTQr1fnEEsa2DalINliZqVeFfllByEwjGufVig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggkibdEs;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E8DD606A31F
	for <mptcp@lists.linux.dev>; Thu, 31 Dec 2026 12:25:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ggkibdEs
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4605A1F000DA;
	Thu, 31 Dec 2026 12:25:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798719905;
	bh=4nS/pyv3vAPjBGJcs7U/nvgcF5rrisKFhIT2Pka2VI0=;
	h=Date:Subject:From:To:Cc:References:In-Reply-To;
	b=ggkibdEsUf0KiqbJfR6yVqB9it6XUJS06f7ikyM+zo3GlcTp0FPf0XtMZ/AxiLkeh
	 TfkaoI3mcjfW405cfQ6PpIub6wJWHt9OERLafHS7TqFh2MMaZT+mr18GLumzg1h3nY
	 jcFC/1QaM+7DyBml8A/HaadYs57ZZV5h0qb/KptEmjW2Os5G91GQWjT9TbXXhz2k5Q
	 mtm/0JcaquKy9RowOqLw9SFHfJfzeTHyFYlFiUAwHTxa/qY9KQFmnKuk2VXC6Lof1T
	 etWce+5/RvSiQT5P4GEFZTFB0+WZTTfdm3TNkVglTW/gqt/CypEpmzids9ILgtEMuq
	 yqtJSENgsL93g==
Message-ID: <9c404f17-0990-457e-b314-5e8d3ddfa157@kernel.org>
Date: Thu, 31 Dec 2026 13:25:03 +0100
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
Subject: Re: [PATCH mptcp-net v2] mptcp: apply cgroup sock_create settings to
 the first subflow
Content-Language: fr
From: Matthieu Baerts <matttbe@kernel.org>
To: Hungyu Lin <dennylin0707@gmail.com>
Cc: mptcp@lists.linux.dev
References: <20261229213901.15625-1-dennylin0707@gmail.com>
 <a02cd3e0-c932-439c-afaf-95292d95b40a@kernel.org>
Autocrypt: addr=matttbe@kernel.org; keydata=
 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
 lzVbFe7fduHbABmYz9cefQpO7wDE/Q==
Organization: NGI0 Core
In-Reply-To: <a02cd3e0-c932-439c-afaf-95292d95b40a@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 31/12/2026 13:20, Matthieu Baerts wrote:
> Hi Hungyu,
> 
> On 29/12/2026 22:39, Hungyu Lin wrote:
>> "ip vrf exec" attaches a BPF_CGROUP_INET_SOCK_CREATE program that binds
>> each new AF_INET and AF_INET6 socket to the VRF device. Such a program
>> can also set the mark and the priority. It is not run for kernel sockets,
>> so with MPTCP it only changes the MPTCP socket, and not the first
>> subflow, created later with sock_create_kern(). Nothing fixes this up
>> afterwards, unless an option like SO_KEEPALIVE was set before: the
>> options are copied only if setsockopt_seq differs, and it starts at 0 on
>> both sides.
> 
> Thank you for the v2, it looks good to me:

New patches for t/upstream-net and t/upstream:
- f170e013b2c0: mptcp: apply cgroup sock_create settings to the first
subflow
- Results: c138f1e24db8..5322926d6221 (export-net)
- Results: 2b4afc04d232..c1737afacc08 (export)

Tests are now in progress:

- export-net:
https://github.com/multipath-tcp/mptcp_net-next/commit/4bacaa20b078b3220ea070842e7ecd1e428f4f4f/checks
- export:
https://github.com/multipath-tcp/mptcp_net-next/commit/4ae5baebe6f2f13c3aba4466f62714a0d5a922e4/checks

Cheers,
Matt
-- 
Sponsored by the NGI0 Core fund.

