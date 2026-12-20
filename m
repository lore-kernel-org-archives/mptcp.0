Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797769188;
	b=3BSNOaxpqdizAEuSMGVkZ7WzoP3qeu5o4+8QEJbYMcD4VkOVpXCtp2PtcVTlM/uQ4/PZ
	 jiZ4rOAp80Zk8uRl1vio0OJURLRcLVqzMLKAL5abumYQOJZXXkGy1OUmGAiQKeLsm2gxt
	 ox9MlvYzBi45x6lLd375fug+0QcxAUR2FyvdNpfRdvJY63KE8FG+Ya0tBXzO3R+8Sn9QZ
	 OIMCpYMXj0+vrlbjOcS9p8uAWKWZO0KsbMR3fbe99eXBuXC9I8DOf4hC9bNAVegJvSnOC
	 NKHFBKgTMejJoKOfv1iIM0jHCEJlZqjJEMeB87EHI3z6HBfJeDbTTyoPhO4RZu3bJKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797769188;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Reply-To:
	 In-Reply-To:References:Subject:Message-ID:Content-Transfer-Encoding:
	 Date:MIME-Version:Content-Type;
	bh=z5sTzatNLV0kGGbatoTvH9czQ0v0jpCwdGnG5J3wet4=;
	b=IxcLbJ3+ya7z/m1uzrGQmGgz8XAepXdb4uTkhGHAujyNmw6GMANh26g54ANs7wQMN98H
	 YbOpuhihfwcPzLqwlLpoyLyyNDxqYKuuyXcziiy8ymf7tGpIld/UL5TaXnwRMJ539OvSh
	 tOAmpM9xLWa1EmGC8umnw/sU9JCB86iXBzbcWRJWn1Fy855xV926pW3i84BDi6SQeVF7x
	 eAhlJkpSqyN2OMKQu/CN6WBs/q9qp1rILFi+cliltw/bxBNGMee/ps7gvcZ+dapDEr8VM
	 bHeDnE88I/OQtT0pPDKzsVKQd8F+AtwHJpmS6U5UMosWy2kJIMdQ6rJrx7YUjCfI3JA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZPCuAqb;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 125FE606A31A
	for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 12:19:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 125FE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FZPCuAqb
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-953d77ea9dcso15178685a.1
        for <mptcp@lists.linux.dev>; Sun, 20 Dec 2026 04:19:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797769187; x=1798373987; darn=lists.linux.dev;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=z5sTzatNLV0kGGbatoTvH9czQ0v0jpCwdGnG5J3wet4=;
        b=FZPCuAqbbEtxKNTLT+tZOm3RYW6Hv+CyIWYtZ8ZWyEJ/i74uzgWjrGvvz3dSgnUfq7
         nuPH5W9wR8NYpHbacD8cZYDp1Xw0eiyugipwCtLKOaXawiNM0GdKZyNBxiK//rHE3M+C
         S6ig2/yaa3d/4anppzJtmNJYDEsFzX0+sJaCpxThzuDUizBU5xOfrOu1bTKK771s0Uxe
         ZJT8apWT9a7PnsASpEg95sqLhBt/BKZdfaJ2ObWY1LG7X47WobpbC3pQytSNvwJgNSQt
         EuOXsz8IPFZeR5QOeb04R5dG8bG4HFZ2ekAhdlLawhREBuOkmCxFedydqPf4nAihpq7s
         DWew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797769187; x=1798373987;
        h=content-type:mime-version:date:content-transfer-encoding:message-id
         :subject:references:in-reply-to:reply-to:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z5sTzatNLV0kGGbatoTvH9czQ0v0jpCwdGnG5J3wet4=;
        b=cccX9zerDSlB57Htbi7uQbmn8YtNWEIcz9df6fbAqFW7nwxOm9Vb9JlJnXM95yIZSi
         6+eiH0D1OIcAZKp6eNXMR6q3yVe4tsFy/bRbZj1vkO0r1GCE6lWBYzFYVT9bqLwwoszm
         +KsIu22ejCpZceiu5voNAfRzLKx9aLy2JpqBCPONff5eqe0J5EyPUaLvqB4Nip6ZWIqh
         UXWy6hi3cUR0WmphOJrg4o9EaPZ/j19zp3j+czzOUTlkwGP05Lsz23siCfzKTeSPolYC
         KckUVJvAq7iPLvVFkzXHNZ/toqp7stGMqpn1SiABROY2KilmgClvz//TnHDEK9DcklZ6
         Y5aQ==
X-Gm-Message-State: AB4q+uHHpVUgzPy8OTRnBQfYDyNWvgLvOBaiwIAZ6I9spJA5KlSwzPwX
	cfFa6n7ONjd2medyrimgqttDbA5LwbFn5Fe4SYUoYbAimcnvVQcWMqh46Au7
X-Gm-Gg: AZFdTZciC7Yw0bihCusxBsBEEk0cXS0mDhpwf9KfBB6P5iks4qtlawUeU6Pezf19pBt
	/aTrwkGSitPBdPjPJtCW55UqOLL+im2l/CFEwZ1ntKuNBUOaUyQldNrd1A0COODvFWZ5JWdP9Et
	CVW/VZqh4A7rx8Gcwpq+6ERdD99H2AgSS6F90tUUpa3lcvlS6VPTSNAdXkHQqGm7/yZBDSUoZw1
	ZPweoh+5oLGTNEkILpYcUQtu+EC6H+RvHhWJxNCUp4SmsRA7k7daIC9QZ4ss/x6GHyLYl7q9JCm
	zQB3mr2RmGGrlVcor5MteV7zPSzoPfV+7OQCvCuSQzjrbqeJ4WBkXUzGUwj+pohGSod6RUvTZzm
	lzom9+PTmZsoMWXz9eXkvceQWvT3W1vpiKDxzWnUb0YiPGCDA6FYrybLLeqFc7TZiZbFx5sYJRu
	koSdVEpR48hiXpSfjzIdyBp7e5Uj3mlSZ9UfVoF6q1QbejvwTu8pmq/pPbz2vFONj/5CVAG7D3O
	iDWebmNfih91q2BM+wNJLTT4ulPUxfHDCyQfVn4Jto21zJAuwzls0XiIMgcMS5gGuvEsL7cN+ob
	kHHYI4WGDABAYDLWf330nN0noyvLFYg8KAgfeIDE864UoCvQx2l6Zo2SKpj8xQ==
X-Received: by 2002:a05:620a:4411:b0:94c:96de:9e5a with SMTP id af79cd13be357-951d9dd72d8mr792376085a.6.1797769187024;
        Sun, 20 Dec 2026 04:19:47 -0800 (PST)
Received: from github.com ([4.227.171.48])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dc34bdaesm330820785a.1.2026.12.20.04.19.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 04:19:46 -0800 (PST)
From: MPTCP CI <wpasupplicant.patchew@gmail.com>
To: Matthieu Baerts <matttbe@kernel.org>
Cc: mptcp@lists.linux.dev
Reply-To: mptcp@lists.linux.dev
In-Reply-To: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
References: <20261220-mptcp-mib-inval-opt-v6-0-3237397e8bf6@kernel.org>
Subject: Re: [PATCH mptcp-next v6 0/3] mptcp: options: MIB for invalid &
 drop suboptions
Message-ID: <e9784bce-5a48-a2e6-e066-35d3965c907a@gmail.com>
Content-Transfer-Encoding: quoted-printable
Date: Sun, 20 Dec 2026 12:19:46 +0000
X-Mailing-List: mptcp@lists.linux.dev
List-Id: <mptcp.lists.linux.dev>
List-Post: <mailto:mptcp@lists.linux.dev>
List-Help: <mailto:mptcp+help@lists.linux.dev>
List-Subscribe: <mailto:mptcp+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:mptcp+unsubscribe@lists.linux.dev>
List-Owner: <mailto:mptcp+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8

Hi Matthieu,

Thank you for your modifications, that's great!

Our CI did some validations and here is its report:

- KVM Validation: normal (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: normal (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (except selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: debug (only selftest_mptcp_join): Success! =E2=9C=85
- KVM Validation: btf-normal (only bpftest_all): Success! =E2=9C=85
- KVM Validation: btf-debug (only bpftest_all): Success! =E2=9C=85
- Perf: Unstable: regression:sched-bidir(2) regression:sched-loss =
regression:sched-serverlim regression:sched-weak-secondary(3) =
validation:sched-loss(2) validation:sched-weak-secondary =E2=9A=A0=EF=B8=8F=
  (6 improvements, 137 new outliers to review)
- Task: https://github.=
com/multipath-tcp/mptcp_net-next/actions/runs/50617280636

Initiator: Patchew Applier
Commits: https://github.com/multipath-tcp/mptcp_=
net-next/commits/3b6a3822a5d4
Patchwork: https://patchwork.kernel.=
org/project/mptcp/list/?series=3D1249367


If there are some issues, you =
can reproduce them using the same environment as
the one used by the CI =
thanks to a docker image, e.g.:

    $ cd [kernel source code]
    $ docker run -v "${PWD}:${PWD}:rw" -w "${PWD}" --privileged --rm -it \
        --pull always mptcp/mptcp-upstream-virtme-docker:latest \
        auto-normal

For more details:

    https://github.=
com/multipath-tcp/mptcp-upstream-virtme-docker


Please note that despite =
all the efforts that have been already done to have a
stable tests suite when executed on a public CI like here, it is possible =
some
reported issues are not due to your modifications. Still, do not =
hesitate to
help us improve that ;-)

Cheers,
MPTCP GH Action bot
Bot operated by Matthieu Baerts (NGI0 Core)
